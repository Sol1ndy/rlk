# 구역 건설 (levelup5_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -60 -21 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -60 -1 210 -41 minecraft:stone
execute if score #zs room matches 6 run fill -20 201 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 7 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -26 200 -52 -23 200 -51 minecraft:gravel
execute if score #zs room matches 9 run fill -17 200 -44 -13 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 10 run fill -29 200 -53 -26 200 -50 minecraft:gravel
execute if score #zs room matches 11 run fill -40 206 -58 -40 208 -54 minecraft:andesite
execute if score #zs room matches 12 run fill -40 210 -59 -40 210 -59 minecraft:cobblestone
execute if score #zs room matches 13 run fill -40 209 -58 -40 210 -54 minecraft:spruce_planks
execute if score #zs room matches 14 run fill -40 203 -50 -40 203 -47 minecraft:deepslate
execute if score #zs room matches 15 run fill -40 206 -47 -40 206 -42 minecraft:spruce_planks
execute if score #zs room matches 15 run fill -40 201 -54 -40 202 -52 minecraft:copper_ore
execute if score #zs room matches 15 run fill -33 209 -60 -31 210 -60 minecraft:tuff
execute if score #zs room matches 15 run fill -25 210 -60 -23 210 -60 minecraft:andesite
execute if score #zs room matches 15 run fill -35 207 -60 -32 209 -60 minecraft:copper_ore
execute if score #zs room matches 15 run fill -28 206 -60 -27 208 -60 minecraft:cobblestone
execute if score #zs room matches 15 run fill -22 208 -60 -22 209 -60 minecraft:tuff
execute if score #zs room matches 15 run fill -38 202 -60 -35 202 -60 minecraft:tuff
execute if score #zs room matches 15 run fill -29 203 -41 -25 205 -41 minecraft:iron_ore
execute if score #zs room matches 15 run fill -38 206 -41 -37 208 -41 minecraft:copper_ore
execute if score #zs room matches 15 run fill -24 206 -41 -21 207 -41 minecraft:cobblestone
execute if score #zs room matches 15 run fill -24 210 -41 -23 210 -41 minecraft:copper_ore
execute if score #zs room matches 15 run fill -29 203 -41 -29 205 -41 minecraft:cobblestone
execute if score #zs room matches 15 run fill -32 203 -41 -29 206 -41 minecraft:andesite
execute if score #zs room matches 15 run fill -1 206 -53 -1 208 -50 minecraft:tuff
execute if score #zs room matches 15 run fill -1 202 -47 -1 203 -44 minecraft:tuff
execute if score #zs room matches 15 run fill -1 201 -44 -1 204 -43 minecraft:cobblestone
execute if score #zs room matches 15 run fill -18 210 -60 -13 210 -60 minecraft:tuff
execute if score #zs room matches 15 run fill -14 210 -60 -11 210 -60 minecraft:tuff
execute if score #zs room matches 15 run fill -13 205 -60 -10 207 -60 minecraft:deepslate
execute if score #zs room matches 15 run fill -6 209 -41 -2 210 -41 minecraft:andesite
execute if score #zs room matches 15 run fill -20 204 -41 -18 206 -41 minecraft:tuff
execute if score #zs room matches 15 run fill -12 202 -41 -7 203 -41 minecraft:copper_ore
execute if score #zs room matches 15 run fill -12 201 -59 -8 201 -59 minecraft:tuff
execute if score #zs room matches 15 run fill -13 201 -58 -12 201 -58 minecraft:tuff
execute if score #zs room matches 15 run fill -8 201 -58 -7 201 -58 minecraft:tuff
execute if score #zs room matches 15 run fill -4 201 -58 -2 201 -58 minecraft:tuff
execute if score #zs room matches 15 run fill -14 201 -57 -13 201 -57 minecraft:tuff
execute if score #zs room matches 15 run fill -7 201 -57 -6 201 -57 minecraft:tuff
execute if score #zs room matches 15 run fill -14 201 -56 -14 201 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -6 201 -56 -6 201 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -13 201 -53 -13 201 -52 minecraft:tuff
execute if score #zs room matches 15 run fill -12 201 -52 -12 201 -51 minecraft:tuff
execute if score #zs room matches 15 run fill -8 201 -52 -8 201 -51 minecraft:tuff
execute if score #zs room matches 15 run fill -34 201 -51 -32 201 -51 minecraft:tuff
execute if score #zs room matches 15 run fill -11 201 -51 -9 201 -51 minecraft:tuff
execute if score #zs room matches 15 run fill -32 201 -48 -32 201 -47 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -47 -33 201 -47 minecraft:tuff
execute if score #zs room matches 15 run fill -31 201 -47 -29 201 -47 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -46 -34 201 -46 minecraft:tuff
execute if score #zs room matches 15 run fill -30 201 -46 -28 201 -46 minecraft:tuff
execute if score #zs room matches 15 run fill -29 201 -45 -28 201 -45 minecraft:tuff
execute if score #zs room matches 15 run fill -28 201 -44 -28 201 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -37 201 -43 -36 201 -43 minecraft:tuff
execute if score #zs room matches 15 run fill -27 201 -43 -27 201 -43 minecraft:tuff
execute if score #zs room matches 15 run fill -36 201 -42 -36 201 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -11 201 -58 -9 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -11 202 -58 -9 202 -52 minecraft:tuff
execute if score #zs room matches 15 run fill -12 201 -57 -12 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -12 202 -57 -12 202 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -8 201 -57 -8 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -8 202 -57 -8 202 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -3 201 -57 -2 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -3 202 -57 -2 202 -57 minecraft:tuff
execute if score #zs room matches 15 run fill -13 201 -56 -13 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -13 202 -56 -13 202 -54 minecraft:tuff
execute if score #zs room matches 15 run fill -7 201 -56 -7 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -7 202 -56 -7 202 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -33 201 -52 -33 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -33 202 -52 -33 202 -52 minecraft:tuff
execute if score #zs room matches 15 run fill -33 201 -46 -31 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -33 202 -46 -31 202 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -34 201 -45 -34 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -34 202 -45 -34 202 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -30 201 -45 -30 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -30 202 -45 -30 202 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -44 -35 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -35 202 -44 -35 202 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -29 201 -44 -29 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -29 202 -44 -29 202 -42 minecraft:tuff
execute if score #zs room matches 15 run fill -32 201 -52 -32 201 -52 minecraft:deepslate
execute if score #zs room matches 15 run fill -32 202 -52 -32 202 -52 minecraft:tuff
execute if score #zs room matches 15 run fill -4 201 -57 -4 201 -57 minecraft:stone
execute if score #zs room matches 15 run fill -4 202 -57 -4 202 -57 minecraft:tuff
execute if score #zs room matches 15 run fill -34 201 -52 -34 201 -52 minecraft:stone
execute if score #zs room matches 15 run fill -34 202 -52 -34 202 -52 minecraft:tuff
execute if score #zs room matches 15 run fill -3 201 -56 -2 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -3 203 -56 -2 203 -56 minecraft:tuff
execute if score #zs room matches 15 run fill -33 201 -53 -33 202 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -33 203 -53 -33 203 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -4 201 -56 -4 202 -56 minecraft:deepslate
execute if score #zs room matches 15 run fill -4 203 -56 -4 203 -56 minecraft:tuff
execute if score #zs room matches 15 run fill -34 201 -53 -34 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -34 203 -53 -34 203 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -32 201 -53 -32 202 -53 minecraft:stone
execute if score #zs room matches 15 run fill -32 203 -53 -32 203 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -3 201 -55 -2 203 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -3 204 -55 -2 204 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -57 -28 203 -57 minecraft:deepslate
execute if score #zs room matches 15 run fill -35 204 -57 -28 204 -57 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -56 -34 203 -55 minecraft:deepslate
execute if score #zs room matches 15 run fill -35 204 -56 -34 204 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -30 201 -56 -28 203 -55 minecraft:deepslate
execute if score #zs room matches 15 run fill -30 204 -56 -28 204 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -4 201 -55 -4 203 -55 minecraft:deepslate
execute if score #zs room matches 15 run fill -4 204 -55 -4 204 -55 minecraft:tuff
execute if score #zs room matches 15 run fill -33 201 -56 -31 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -33 204 -56 -31 204 -54 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -54 -34 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -35 204 -54 -34 204 -54 minecraft:tuff
execute if score #zs room matches 15 run fill -30 201 -54 -28 203 -54 minecraft:stone
execute if score #zs room matches 15 run fill -30 204 -54 -28 204 -54 minecraft:tuff
execute if score #zs room matches 15 run fill -4 201 -54 -2 204 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -4 205 -54 -2 205 -48 minecraft:tuff
execute if score #zs room matches 15 run fill -6 201 -53 -5 204 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 15 run fill -6 205 -53 -5 205 -48 minecraft:tuff
execute if score #zs room matches 15 run fill -6 201 -54 -5 204 -54 minecraft:deepslate
execute if score #zs room matches 15 run fill -6 205 -54 -5 205 -54 minecraft:tuff
execute if score #zs room matches 15 run fill -7 201 -52 -7 204 -51 minecraft:deepslate
execute if score #zs room matches 15 run fill -7 205 -52 -7 205 -51 minecraft:tuff
execute if score #zs room matches 15 run fill -7 201 -54 -7 204 -53 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -54 -7 205 -53 minecraft:tuff
execute if score #zs room matches 15 run fill -7 201 -50 -7 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -7 205 -50 -7 205 -47 minecraft:tuff
execute if score #zs room matches 15 run fill -6 201 -47 -2 204 -47 minecraft:stone
execute if score #zs room matches 15 run fill -6 205 -47 -2 205 -47 minecraft:tuff
execute if score #zs room matches 15 run fill -36 201 -46 -36 207 -44 minecraft:stone
execute if score #zs room matches 15 run fill -36 208 -46 -36 208 -44 minecraft:tuff
execute if score #zs room matches 15 run fill -37 201 -45 -37 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -37 208 -45 -37 208 -45 minecraft:tuff
execute if score #zs room matches 15 run fill -35 201 -45 -35 207 -45 minecraft:stone
execute if score #zs room matches 15 run fill -35 208 -45 -35 208 -45 minecraft:tuff
execute if score #zs room matches 15 run setblock -4 201 -58 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 202 -57 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 203 -56 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -4 204 -55 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 201 -58 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 202 -57 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 203 -56 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -3 204 -55 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 201 -58 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 202 -57 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 203 -56 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 run setblock -2 204 -55 minecraft:cobblestone_stairs[facing=south]
execute if score #zs room matches 15 positioned -22 201 -57 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 15 positioned -37 201 -50 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 15 positioned -27 201 -48 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 15 positioned -38 201 -46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 15 positioned -18 201 -57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 15 positioned -5 206 -48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 15 positioned -27 201 -51 run function rlk:room/prop/m_pebble
execute if score #zs room matches 15 positioned -24 201 -48 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 15 run setblock -27 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 15 run setblock -10 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 15 run setblock -38 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 15 run setblock -6 203 -42 minecraft:wall_torch[facing=north]
return 16
