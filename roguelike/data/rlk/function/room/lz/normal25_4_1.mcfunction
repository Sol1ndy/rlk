# 구역 건설 (normal25_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 30 200 -58 31 200 -56 minecraft:deepslate
execute if score #zs room matches 3 run fill 32 200 -46 33 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 32 200 -28 33 200 -26 minecraft:deepslate
execute if score #zs room matches 3 run fill 20 209 -56 20 210 -55 minecraft:deepslate
execute if score #zs room matches 3 run fill 20 207 -53 20 209 -48 minecraft:iron_ore
execute if score #zs room matches 3 run fill 20 210 -48 20 210 -43 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 206 -43 20 207 -43 minecraft:andesite
execute if score #zs room matches 3 run fill 39 209 -52 39 210 -51 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 39 206 -55 39 209 -50 minecraft:tuff
execute if score #zs room matches 3 run fill 39 209 -50 39 209 -48 minecraft:tuff
execute if score #zs room matches 3 run fill 39 203 -51 39 204 -47 minecraft:iron_ore
execute if score #zs room matches 3 run fill 39 204 -57 39 204 -55 minecraft:tuff
execute if score #zs room matches 3 run fill 39 207 -48 39 209 -47 minecraft:coal_ore
execute if score #zs room matches 3 run fill 22 210 -60 24 210 -60 minecraft:iron_ore
execute if score #zs room matches 3 run fill 32 207 -60 35 207 -60 minecraft:copper_ore
execute if score #zs room matches 3 run fill 32 208 -60 35 210 -60 minecraft:deepslate
execute if score #zs room matches 3 run fill 32 203 -60 34 203 -60 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 28 209 -60 28 210 -60 minecraft:tuff
execute if score #zs room matches 3 run fill 31 206 -60 36 207 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 207 -23 20 210 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 20 204 -35 20 207 -30 minecraft:iron_ore
execute if score #zs room matches 3 run fill 20 209 -35 20 210 -30 minecraft:andesite
execute if score #zs room matches 3 run fill 20 204 -33 20 207 -29 minecraft:copper_ore
execute if score #zs room matches 3 run fill 20 207 -30 20 210 -30 minecraft:andesite
execute if score #zs room matches 3 run fill 20 208 -30 20 209 -25 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 206 -31 39 208 -31 minecraft:deepslate
execute if score #zs room matches 3 run fill 39 203 -37 39 203 -33 minecraft:andesite
execute if score #zs room matches 3 run fill 39 203 -22 39 205 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 204 -29 39 205 -24 minecraft:coal_ore
execute if score #zs room matches 3 run fill 39 203 -27 39 205 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 27 205 -21 27 207 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 21 208 -21 25 209 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill 31 203 -21 34 203 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 21 201 -48 25 201 -48 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 -47 26 201 -47 minecraft:tuff
execute if score #zs room matches 3 run fill 27 201 -46 27 201 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 -45 26 201 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 25 201 -44 25 201 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 21 201 -40 24 201 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 -35 31 201 -35 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 -34 26 201 -29 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -34 31 201 -28 minecraft:tuff
execute if score #zs room matches 3 run fill 27 201 -29 28 201 -28 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -29 30 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -28 29 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 34 201 -27 38 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -23 38 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -47 25 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 -47 25 202 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -46 21 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 -46 21 202 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -46 26 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 -46 26 202 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -45 25 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 -45 25 202 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 -44 24 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 24 202 -44 24 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -41 23 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 202 -41 23 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 -34 30 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 27 202 -34 30 202 -33 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 -32 28 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 27 202 -32 28 202 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -30 30 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 29 202 -30 30 202 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -29 29 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 29 202 -29 29 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -26 38 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 37 202 -26 38 202 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -25 37 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 37 202 -25 37 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 -24 38 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 38 202 -24 38 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -46 24 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 203 -46 24 203 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -44 23 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 203 -44 23 203 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 -25 38 202 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 38 203 -25 38 203 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -46 29 206 -46 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 207 -46 29 207 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -48 31 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 30 207 -48 31 207 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -47 29 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -47 29 207 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -46 30 206 -46 minecraft:stone
execute if score #zs room matches 4 run fill 30 207 -46 30 207 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -45 21 207 -45 minecraft:deepslate
execute if score #zs room matches 4 run fill 21 208 -45 21 208 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -32 29 207 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 208 -32 29 208 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -44 21 207 -41 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -44 21 208 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -32 30 207 -31 minecraft:stone
execute if score #zs room matches 4 run fill 30 208 -32 30 208 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 20 186 -58 25 199 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill 27 186 -58 39 199 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 186 -54 32 199 -51 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 186 -57 24 186 -54 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 187 -57 24 188 -54 minecraft:lava
execute if score #zs room matches 6 run fill 21 189 -57 24 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 28 186 -57 38 186 -54 minecraft:deepslate
execute if score #zs room matches 6 run fill 28 187 -57 38 188 -54 minecraft:lava
execute if score #zs room matches 6 run fill 28 189 -57 38 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 28 186 -53 31 186 -52 minecraft:deepslate
execute if score #zs room matches 6 run fill 28 187 -53 31 188 -52 minecraft:lava
execute if score #zs room matches 6 run fill 28 189 -53 31 201 -52 minecraft:air
execute if score #zs room matches 6 positioned 34 201 -46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 36 201 -29 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 37 201 -35 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 26 201 -59 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned 35 201 -32 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned 23 201 -51 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned 37 201 -50 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 33 201 -40 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 28 201 -43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 24 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 33 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 run setblock 29 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 21 203 -58 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 21 205 -33 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 23 203 -22 minecraft:wall_torch[facing=north]
return 7
