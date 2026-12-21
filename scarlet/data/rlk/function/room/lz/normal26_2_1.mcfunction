# 구역 건설 (normal26_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -21 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -20 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 -9 -13 200 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill -34 200 -5 -32 200 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 200 -9 -16 200 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill -34 200 -11 -33 200 -9 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 -13 -11 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -21 200 -15 -18 200 -13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 202 -6 -40 203 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 208 -6 -40 209 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 205 -4 -40 208 -3 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 207 -9 -40 209 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 201 -7 -40 204 -4 minecraft:deepslate
execute if score #zs room matches 4 run fill -28 204 -20 -27 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 206 -20 -24 209 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -23 210 -20 -22 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -34 210 -20 -29 210 -20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -40 206 -1 -37 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -29 209 -1 -28 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -38 203 -1 -33 206 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 209 -10 -1 210 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -1 208 -7 -1 208 -5 minecraft:coal_ore
execute if score #zs room matches 4 run fill -1 202 -14 -1 205 -12 minecraft:coal_ore
execute if score #zs room matches 4 run fill -1 207 -6 -1 208 -4 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 -18 -1 202 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 208 -5 -1 210 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill -6 207 -20 -2 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -10 204 -20 -8 207 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 204 -20 -10 204 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -5 207 -20 -2 208 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 205 8 -20 206 11 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 201 3 -20 202 8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 1 -20 209 2 minecraft:andesite
execute if score #zs room matches 4 run fill -20 208 3 -20 210 8 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 14 -20 207 17 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 5 -20 205 6 minecraft:coal_ore
execute if score #zs room matches 4 run fill -1 206 12 -1 206 17 minecraft:tuff
execute if score #zs room matches 4 run fill -1 205 4 -1 206 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 205 18 -1 206 18 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 203 1 -1 204 5 minecraft:andesite
execute if score #zs room matches 4 run fill -1 208 13 -1 208 18 minecraft:deepslate
execute if score #zs room matches 4 run fill -16 201 19 -11 204 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -4 204 19 -2 204 19 minecraft:andesite
execute if score #zs room matches 4 run fill -19 205 19 -16 207 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -10 206 19 -6 207 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -8 205 19 -4 208 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -19 207 19 -15 207 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -28 201 -14 -24 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 -13 -28 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -13 -23 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 -12 -29 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 -12 -23 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -9 -24 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 -5 -7 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 -4 -4 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -3 -7 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -2 -10 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 1 -12 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 2 -14 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 2 -11 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 3 -18 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 4 -19 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 5 -10 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 12 -10 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 13 -17 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 15 -14 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 16 -15 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 16 -11 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 17 -12 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 18 -12 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -13 -25 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -27 202 -13 -25 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -12 -28 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -28 202 -12 -28 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -12 -24 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 202 -12 -24 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -4 -7 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -4 -7 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -3 -10 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -3 -10 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -2 -11 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -2 -11 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 1 -11 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 1 -11 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 4 -13 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 4 -13 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 5 -18 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 5 -18 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 5 -12 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 5 -12 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 13 -11 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -13 202 13 -11 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 14 -14 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 14 -14 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 16 -12 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 16 -12 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 13 -14 202 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 203 13 -14 203 13 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 13 -16 202 13 minecraft:stone
execute if score #zs room matches 5 run fill -16 203 13 -16 203 13 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 9 -16 203 9 minecraft:deepslate
execute if score #zs room matches 5 run fill -18 204 9 -16 204 9 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 9 -12 203 11 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 204 9 -12 204 11 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 10 -13 203 11 minecraft:deepslate
execute if score #zs room matches 5 run fill -15 204 10 -13 204 11 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 9 -19 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -19 204 9 -19 204 12 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 9 -13 203 9 minecraft:stone
execute if score #zs room matches 5 run fill -15 204 9 -13 204 9 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 10 -16 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -18 204 10 -16 204 12 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 12 -12 203 12 minecraft:stone
execute if score #zs room matches 5 run fill -15 204 12 -12 204 12 minecraft:tuff
execute if score #zs room matches 5 run fill -19 186 -20 -15 199 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill -19 186 -12 -15 199 -7 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 186 -7 -20 199 -1 minecraft:deepslate
execute if score #zs room matches 6 run fill -19 186 -5 -15 199 0 minecraft:deepslate
execute if score #zs room matches 7 run fill -8 186 -1 -4 199 5 minecraft:deepslate
execute if score #zs room matches 7 run fill -8 186 7 -4 199 13 minecraft:deepslate
execute if score #zs room matches 8 run fill -8 186 15 -4 199 19 minecraft:deepslate
execute if score #zs room matches 8 run fill -18 186 -19 -16 186 -15 minecraft:deepslate
execute if score #zs room matches 8 run fill -18 187 -19 -16 188 -15 minecraft:lava
execute if score #zs room matches 8 run fill -18 189 -19 -16 201 -15 minecraft:air
execute if score #zs room matches 8 run fill -18 186 -11 -16 186 -8 minecraft:deepslate
execute if score #zs room matches 8 run fill -18 187 -11 -16 188 -8 minecraft:lava
execute if score #zs room matches 8 run fill -18 189 -11 -16 201 -8 minecraft:air
execute if score #zs room matches 8 run fill -27 186 -6 -21 186 -2 minecraft:deepslate
execute if score #zs room matches 8 run fill -27 187 -6 -21 188 -2 minecraft:lava
execute if score #zs room matches 8 run fill -27 189 -6 -21 201 -2 minecraft:air
execute if score #zs room matches 9 run fill -18 186 -4 -16 186 -1 minecraft:deepslate
execute if score #zs room matches 9 run fill -18 187 -4 -16 188 -1 minecraft:lava
execute if score #zs room matches 9 run fill -18 189 -4 -16 201 -1 minecraft:air
execute if score #zs room matches 9 run fill -7 186 0 -5 186 4 minecraft:deepslate
execute if score #zs room matches 9 run fill -7 187 0 -5 188 4 minecraft:lava
execute if score #zs room matches 9 run fill -7 189 0 -5 201 4 minecraft:air
execute if score #zs room matches 9 run fill -7 186 8 -5 186 12 minecraft:deepslate
execute if score #zs room matches 9 run fill -7 187 8 -5 188 12 minecraft:lava
execute if score #zs room matches 9 run fill -7 189 8 -5 201 12 minecraft:air
execute if score #zs room matches 9 run fill -7 186 16 -5 186 18 minecraft:deepslate
execute if score #zs room matches 9 run fill -7 187 16 -5 188 18 minecraft:lava
execute if score #zs room matches 9 run fill -7 189 16 -5 201 18 minecraft:air
execute if score #zs room matches 9 positioned -37 201 -13 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned -15 202 3 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -4 201 3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -36 201 -2 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -17 203 6 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -31 201 -6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -10 203 -4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -29 202 -13 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -22 201 -7 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -10 201 -16 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -30 201 -2 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -19 201 -18 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -37 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -15 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -2 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -18 203 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -22 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -6 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -17 201 -12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -20 201 -10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -10 202 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -24 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -39 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -15 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -2 203 -14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -33 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -22 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -37 203 -19 minecraft:wall_torch[facing=south]
return 10
