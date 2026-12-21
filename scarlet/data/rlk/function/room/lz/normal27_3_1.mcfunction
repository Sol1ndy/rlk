# 구역 건설 (normal27_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -48 10 200 -45 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 200 -52 21 200 -49 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 200 -51 17 200 -48 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 201 -48 0 202 -46 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -50 0 204 -45 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 209 -49 0 210 -49 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -55 0 202 -55 minecraft:tuff
execute if score #zs room matches 3 run fill 3 208 -60 6 210 -60 minecraft:coal_ore
execute if score #zs room matches 3 run fill 1 201 -60 4 201 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 13 203 -60 14 203 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill 5 209 -60 10 210 -60 minecraft:tuff
execute if score #zs room matches 3 run fill 10 208 -60 15 209 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 3 209 -60 4 210 -60 minecraft:deepslate
execute if score #zs room matches 3 run fill 13 203 -41 17 206 -41 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 10 204 -41 15 204 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -41 18 202 -41 minecraft:deepslate
execute if score #zs room matches 3 run fill 39 203 -56 39 205 -54 minecraft:cobblestone
execute if score #zs room matches 3 run fill 39 201 -46 39 201 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 39 210 -47 39 210 -46 minecraft:coal_ore
execute if score #zs room matches 3 run fill 39 207 -55 39 207 -51 minecraft:iron_ore
execute if score #zs room matches 3 run fill 39 201 -53 39 201 -50 minecraft:cobblestone
execute if score #zs room matches 3 run fill 31 209 -60 31 209 -60 minecraft:tuff
execute if score #zs room matches 3 run fill 34 209 -60 36 210 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 23 202 -60 28 202 -60 minecraft:iron_ore
execute if score #zs room matches 3 run fill 31 205 -60 32 207 -60 minecraft:coal_ore
execute if score #zs room matches 3 run fill 34 205 -41 38 207 -41 minecraft:coal_ore
execute if score #zs room matches 3 run fill 23 208 -41 28 208 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 25 202 -41 25 203 -41 minecraft:iron_ore
execute if score #zs room matches 3 run fill 20 201 -41 25 203 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill 29 205 -41 32 207 -41 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:tuff
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:tuff
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:tuff
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:tuff
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 33 203 -45 37 203 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 32 201 -44 32 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 32 203 -44 32 203 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 -44 38 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 38 203 -44 38 203 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -59 20 205 -59 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 206 -59 20 206 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -59 21 205 -59 minecraft:stone
execute if score #zs room matches 4 run fill 21 206 -59 21 206 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -48 30 206 -47 minecraft:stone
execute if score #zs room matches 4 run fill 29 207 -48 30 207 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -42 27 206 -42 minecraft:stone
execute if score #zs room matches 4 run fill 25 207 -42 27 207 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 0 186 -60 8 199 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill 11 186 -60 15 199 -48 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:lava
execute if score #zs room matches 6 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:lava
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 positioned 33 203 -46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 15 201 -56 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned 7 201 -47 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned 37 201 -49 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 30 201 -57 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 26 201 -50 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned 38 201 -55 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 1 201 -55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 22 202 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 6 201 -57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 24 201 -55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 6 201 -43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 27 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 203 -56 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 23 204 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 34 206 -42 minecraft:wall_torch[facing=north]
return 7
