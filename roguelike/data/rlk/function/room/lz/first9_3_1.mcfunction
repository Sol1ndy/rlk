# 구역 건설 (first9_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -35 200 -31 -32 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 -25 -3 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 -34 -29 200 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 200 -27 -3 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 -26 -6 200 -23 minecraft:deepslate
execute if score #zs room matches 4 run fill -29 200 -24 -27 200 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 200 -25 -8 200 -24 minecraft:gravel
execute if score #zs room matches 4 run fill -12 200 -27 -8 200 -24 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 200 -32 -17 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 -5 -23 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill -31 200 -8 -28 200 -7 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 208 -33 -40 210 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 201 -34 -40 201 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 203 -37 -40 204 -34 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 206 -25 -40 206 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -40 209 -32 -40 210 -28 minecraft:deepslate
execute if score #zs room matches 4 run fill -33 210 -40 -30 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -28 204 -40 -28 206 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -39 201 -40 -37 201 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -35 205 -40 -34 208 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -38 210 -40 -34 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -40 204 -9 -40 205 -7 minecraft:iron_ore
execute if score #zs room matches 4 run fill -40 207 -10 -40 209 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -40 204 -19 -40 205 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 209 -5 -40 209 -4 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 201 -15 -21 201 -10 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 201 -3 -21 202 -3 minecraft:andesite
execute if score #zs room matches 4 run fill -21 201 -15 -21 201 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 204 -20 -21 206 -19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -26 201 -1 -22 202 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill -33 210 -1 -29 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 201 -1 -25 202 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 203 -37 -1 206 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -1 205 -39 -1 205 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -34 -1 210 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -11 202 -40 -10 203 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 204 -40 -11 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -9 202 -40 -6 204 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 206 -21 -5 208 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -16 206 -21 -15 207 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -13 210 -21 -8 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -19 208 -21 -15 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -39 -38 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -39 -29 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -36 -37 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -36 -31 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -35 -38 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -35 -32 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -35 -30 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -34 -35 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -27 -14 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -26 -18 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -26 -14 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -25 -19 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -25 -14 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -24 -20 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -21 -21 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -10 -35 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -9 -39 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -9 -33 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -8 -32 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -7 -34 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -6 -37 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -39 -31 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -39 -31 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -36 -32 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -36 202 -36 -32 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -25 -15 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -24 -19 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -24 -16 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 -24 -16 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -23 -17 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 -23 -17 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -9 -36 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -9 -36 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -8 -39 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 -8 -39 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -8 -34 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -8 -34 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -7 -37 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -7 -37 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -6 -38 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -6 -38 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -7 -38 202 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 203 -7 -38 203 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -6 -39 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 203 -6 -39 203 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -10 -30 205 -9 minecraft:stone
execute if score #zs room matches 5 run fill -31 206 -10 -30 206 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -38 -8 207 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill -11 208 -38 -8 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -39 -8 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill -11 208 -39 -8 208 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -26 -16 207 -25 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -26 -16 208 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -25 -18 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -18 208 -25 -18 208 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -24 -17 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -24 -17 208 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -4 -39 207 -2 minecraft:stone
execute if score #zs room matches 5 run fill -39 208 -4 -39 208 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -12 186 -33 -7 199 -21 minecraft:deepslate
execute if score #zs room matches 6 run fill -40 186 -21 -33 199 -13 minecraft:deepslate
execute if score #zs room matches 7 run fill -11 186 -32 -8 186 -22 minecraft:deepslate
execute if score #zs room matches 7 run fill -11 187 -32 -8 188 -22 minecraft:lava
execute if score #zs room matches 7 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 8 run fill -39 186 -20 -34 186 -14 minecraft:deepslate
execute if score #zs room matches 8 run fill -39 187 -20 -34 188 -14 minecraft:lava
execute if score #zs room matches 8 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 8 positioned -22 201 -31 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 8 positioned -35 201 -33 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -28 201 -21 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned -30 201 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -33 201 -17 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned -24 201 -36 run function rlk:room/prop/m_work
execute if score #zs room matches 8 positioned -7 201 -26 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -25 201 -24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -20 202 -22 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -38 201 -23 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -20 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -11 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -28 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -12 201 -33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -34 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -37 201 -28 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 run setblock -5 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -22 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -18 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -18 205 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -39 203 -27 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -36 203 -2 minecraft:wall_torch[facing=north]
return 9
