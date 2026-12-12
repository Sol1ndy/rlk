# 구역 건설 (normal15_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -26 200 -38 -24 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 -4 -50 200 -2 minecraft:cobblestone
execute if score #zs room matches 4 run fill -39 200 -16 -37 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 -10 -22 200 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 200 -7 -29 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill -54 200 -8 -53 200 -5 minecraft:gravel
execute if score #zs room matches 4 run fill -23 200 -11 -22 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill -60 205 -13 -60 205 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 204 -15 -60 206 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 201 -18 -60 202 -14 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 -5 -60 210 -4 minecraft:andesite
execute if score #zs room matches 4 run fill -60 208 -5 -60 208 -2 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 204 -20 -55 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -58 209 -20 -54 210 -20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -56 203 -20 -52 204 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -54 203 -20 -51 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -54 206 -20 -51 209 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill -43 210 -1 -42 210 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill -55 208 -1 -50 208 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill -47 204 -1 -43 205 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -60 201 -1 -59 201 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -43 201 -1 -42 202 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -40 207 -30 -40 208 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -38 -40 201 -34 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -40 205 -34 -40 206 -32 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 204 -40 -40 205 -39 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 201 -30 -21 202 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 207 -30 -21 209 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 205 -35 -21 205 -32 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 206 -27 -21 206 -25 minecraft:coal_ore
execute if score #zs room matches 4 run fill -33 208 -40 -31 210 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill -32 210 -40 -30 210 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -32 203 -40 -32 204 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -34 207 -40 -29 207 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -24 209 -40 -21 210 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -32 202 -40 -31 204 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 210 -6 -21 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -21 207 -4 -21 209 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -21 209 -19 -21 209 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 208 -11 -21 210 -8 minecraft:andesite
execute if score #zs room matches 4 run fill -21 203 -12 -21 204 -12 minecraft:coal_ore
execute if score #zs room matches 4 run fill -26 203 -1 -23 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -35 202 -1 -34 203 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 207 -1 -26 207 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -31 205 -1 -27 206 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -1 -37 202 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 209 -1 -26 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -34 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -30 -22 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -29 -28 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -22 201 -29 -22 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 -28 -29 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -26 -27 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 -26 -23 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -25 -24 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 -24 -25 201 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -19 -55 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -18 -54 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -17 -54 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -12 -56 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -12 -35 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -11 -57 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -11 -55 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -11 -37 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 -10 -49 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 -10 -35 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 -9 -38 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -8 -38 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -6 -37 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -5 -36 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 -5 -32 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 -4 -34 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -29 -23 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -27 202 -29 -23 202 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -26 -24 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -26 202 -26 -24 202 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -25 -28 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -28 202 -25 -28 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -18 -57 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -18 -57 202 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -17 -56 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -56 202 -17 -56 202 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -11 -50 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -11 -50 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -10 -36 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -36 202 -10 -36 202 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -9 -37 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -9 -37 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -23 minecraft:stone
execute if score #zs room matches 5 run fill -28 202 -23 -28 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -11 -51 201 -11 minecraft:stone
execute if score #zs room matches 5 run fill -51 202 -11 -51 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -11 -49 201 -11 minecraft:stone
execute if score #zs room matches 5 run fill -49 202 -11 -49 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -24 -29 202 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -29 203 -24 -29 203 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -16 -49 202 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -51 203 -16 -49 203 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -12 -52 202 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill -52 203 -12 -52 203 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -12 -48 202 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill -48 203 -12 -48 203 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -25 -29 202 -25 minecraft:stone
execute if score #zs room matches 5 run fill -29 203 -25 -29 203 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -23 -29 202 -23 minecraft:stone
execute if score #zs room matches 5 run fill -29 203 -23 -29 203 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -16 -52 202 -13 minecraft:stone
execute if score #zs room matches 5 run fill -52 203 -16 -52 203 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -16 -48 202 -13 minecraft:stone
execute if score #zs room matches 5 run fill -48 203 -16 -48 203 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -12 -49 202 -12 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 -12 -49 203 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -24 -31 203 -23 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 204 -24 -31 204 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -26 -30 203 -25 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -26 -30 204 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -24 -34 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -24 -34 204 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -24 -30 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill -30 204 -24 -30 204 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -24 -22 207 -20 minecraft:stone
execute if score #zs room matches 5 run fill -23 208 -24 -22 208 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -18 -30 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill -31 208 -18 -30 208 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -29 186 -40 -21 199 -32 minecraft:deepslate
execute if score #zs room matches 6 run fill -46 186 -7 -40 199 -1 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 186 -39 -22 186 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 187 -39 -22 188 -33 minecraft:lava
execute if score #zs room matches 7 run fill -28 189 -39 -22 201 -33 minecraft:air
execute if score #zs room matches 7 run fill -45 186 -6 -41 186 -2 minecraft:deepslate
execute if score #zs room matches 7 run fill -45 187 -6 -41 188 -2 minecraft:lava
execute if score #zs room matches 7 run fill -45 189 -6 -41 201 -2 minecraft:air
execute if score #zs room matches 7 positioned -42 201 -9 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -35 201 -31 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -45 201 -15 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned -55 201 -2 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 7 positioned -33 201 -35 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 7 positioned -34 201 -28 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned -27 202 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 7 positioned -38 202 -11 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned -51 201 -17 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -36 201 -17 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 7 positioned -42 201 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -22 201 -33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -49 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -31 205 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -38 201 -24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -43 201 -5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -31 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -35 202 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -50 204 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 run setblock -37 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock -39 203 -21 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -39 203 -32 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -35 204 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -39 203 -31 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -52 203 -2 minecraft:wall_torch[facing=north]
return 8
