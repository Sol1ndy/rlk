# 구역 건설 (levelup8_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -38 200 -55 -34 200 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -44 200 -26 -40 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill -25 200 -58 -23 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -42 200 -56 -40 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 -57 -32 200 -55 minecraft:deepslate
execute if score #zs room matches 5 run fill -32 200 -57 -31 200 -54 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -59 minecraft:andesite
execute if score #zs room matches 5 run fill -60 203 -52 -60 204 -48 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 205 -58 -60 207 -57 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 201 -58 -60 203 -54 minecraft:coal_ore
execute if score #zs room matches 5 run fill -59 205 -60 -59 205 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -52 204 -60 -48 207 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -49 206 -60 -46 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -60 208 -28 -60 210 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 204 -24 -60 205 -22 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -36 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 206 -39 -60 206 -36 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 207 -35 -60 210 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -58 202 -21 -54 204 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -58 206 -21 -57 208 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -53 201 -21 -48 203 -21 minecraft:iron_ore
execute if score #zs room matches 5 run fill -21 203 -60 -21 203 -58 minecraft:copper_ore
execute if score #zs room matches 5 run fill -21 208 -48 -21 208 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -42 -21 210 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -21 209 -56 -21 210 -55 minecraft:iron_ore
execute if score #zs room matches 5 run fill -21 209 -54 -21 210 -50 minecraft:coal_ore
execute if score #zs room matches 5 run fill -30 209 -60 -29 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -39 207 -60 -34 207 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 201 -60 -33 201 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -27 205 -60 -27 206 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -21 210 -38 -21 210 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -21 207 -26 -21 210 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -33 -21 210 -28 minecraft:copper_ore
execute if score #zs room matches 5 run fill -28 209 -21 -28 210 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -30 205 -21 -25 207 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -24 201 -21 -24 204 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -29 204 -21 -25 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -27 203 -21 -27 204 -21 minecraft:iron_ore
execute if score #zs room matches 5 run fill -39 204 -21 -36 206 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -41 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -51 201 -59 -51 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -59 -46 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -58 -45 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -56 -46 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -55 -27 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -55 -23 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -54 -47 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -54 -28 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -54 -22 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -53 -48 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -53 -25 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -52 -49 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -46 -55 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -45 -58 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -45 -53 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -45 -48 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -44 -51 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -44 -45 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -43 -52 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -43 -49 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -43 -45 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -41 -31 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -40 -35 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -38 -53 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -37 -51 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -36 -32 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -35 -46 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -35 -42 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -35 -36 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -34 -49 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -32 -37 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -32 -32 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -31 -55 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -31 -38 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -31 -34 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -30 -53 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -30 -33 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -29 -55 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -29 -52 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -28 -53 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -27 -54 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -27 -51 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -57 201 -26 -57 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 -24 -31 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -23 -32 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -22 -34 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 -59 -50 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -50 202 -59 -50 202 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -59 -47 201 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 202 -59 -47 202 -59 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -58 -47 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -47 202 -58 -47 202 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -46 201 -57 -46 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -46 202 -57 -46 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 -55 -50 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -50 202 -55 -50 202 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -55 -48 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 202 -55 -48 202 -54 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 -54 -49 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -49 202 -54 -49 202 -54 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -43 -46 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 202 -43 -46 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 -42 -49 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -50 202 -42 -49 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -40 -51 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -51 202 -40 -51 202 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -32 -33 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -34 202 -32 -33 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -31 -33 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -33 202 -31 -33 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -29 -56 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -58 202 -29 -56 202 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -55 201 -28 -54 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -55 202 -28 -54 202 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -27 -57 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -58 202 -27 -57 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -26 -58 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -58 202 -26 -58 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -25 -59 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -59 202 -25 -59 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -24 -32 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -32 202 -24 -32 202 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 -59 -49 202 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -49 203 -59 -49 203 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -58 -48 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 203 -58 -48 203 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 -55 -49 202 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -49 203 -55 -49 203 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -46 -51 205 -46 minecraft:deepslate
execute if score #zs room matches 6 run fill -51 206 -46 -51 206 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -47 -51 205 -47 minecraft:stone
execute if score #zs room matches 6 run fill -52 206 -47 -51 206 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -46 -52 205 -46 minecraft:stone
execute if score #zs room matches 6 run fill -52 206 -46 -52 206 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -33 -52 205 -32 minecraft:stone
execute if score #zs room matches 6 run fill -53 206 -33 -52 206 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -52 -31 207 -51 minecraft:deepslate
execute if score #zs room matches 6 run fill -32 208 -52 -31 208 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 -57 -49 207 -56 minecraft:stone
execute if score #zs room matches 6 run fill -50 208 -57 -49 208 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -55 -25 207 -54 minecraft:stone
execute if score #zs room matches 6 run fill -26 208 -55 -25 208 -54 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -29 -59 207 -26 minecraft:stone
execute if score #zs room matches 6 run fill -59 208 -29 -59 208 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -60 186 -60 -53 199 -51 minecraft:deepslate
execute if score #zs room matches 7 run fill -47 186 -33 -42 199 -27 minecraft:deepslate
execute if score #zs room matches 7 run fill -59 186 -59 -54 186 -52 minecraft:deepslate
execute if score #zs room matches 7 run fill -59 187 -59 -54 188 -52 minecraft:lava
execute if score #zs room matches 8 run fill -59 189 -59 -54 201 -52 minecraft:air
execute if score #zs room matches 8 run fill -46 186 -32 -43 186 -28 minecraft:deepslate
execute if score #zs room matches 8 run fill -46 187 -32 -43 188 -28 minecraft:lava
execute if score #zs room matches 8 run fill -46 189 -32 -43 201 -28 minecraft:air
execute if score #zs room matches 8 positioned -42 201 -49 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -33 202 -37 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -39 201 -27 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -35 202 -22 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -54 201 -38 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 8 positioned -53 202 -44 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 8 positioned -50 203 -40 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned -48 201 -52 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -38 201 -54 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned -50 201 -51 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -33 202 -29 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -45 202 -43 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -31 201 -43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -28 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -56 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -39 201 -36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -48 204 -56 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -40 201 -59 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -43 201 -38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -32 201 -57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -23 201 -24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -34 201 -26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -33 202 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock -22 208 -33 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -22 203 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -34 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -46 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -22 205 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -59 203 -38 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -38 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -30 203 -59 minecraft:wall_torch[facing=south]
return 9
