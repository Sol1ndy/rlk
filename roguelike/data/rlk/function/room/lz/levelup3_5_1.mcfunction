# 구역 건설 (levelup3_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -48 200 14 -44 200 15 minecraft:deepslate
execute if score #zs room matches 3 run fill -48 200 19 -44 200 21 minecraft:cobblestone
execute if score #zs room matches 3 run fill -48 200 25 -44 200 26 minecraft:gravel
execute if score #zs room matches 3 run fill -54 200 23 -51 200 25 minecraft:cobblestone
execute if score #zs room matches 3 run fill -56 200 10 -52 200 12 minecraft:cobblestone
execute if score #zs room matches 3 run fill -46 200 21 -42 200 24 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 209 10 -60 210 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 205 3 -60 208 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 204 5 -60 207 7 minecraft:iron_ore
execute if score #zs room matches 3 run fill -60 207 0 -60 208 1 minecraft:andesite
execute if score #zs room matches 3 run fill -60 201 4 -60 202 4 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 209 15 -41 210 18 minecraft:tuff
execute if score #zs room matches 3 run fill -41 207 14 -41 210 17 minecraft:tuff
execute if score #zs room matches 3 run fill -41 201 2 -41 201 4 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 201 10 -41 201 15 minecraft:andesite
execute if score #zs room matches 3 run fill -60 201 0 -59 202 0 minecraft:tuff
execute if score #zs room matches 3 run fill -54 209 0 -49 210 0 minecraft:andesite
execute if score #zs room matches 3 run fill -48 207 0 -46 210 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -46 208 0 -41 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -58 205 0 -54 207 0 minecraft:andesite
execute if score #zs room matches 3 run fill -60 201 27 -60 201 29 minecraft:coal_ore
execute if score #zs room matches 3 run fill -60 206 35 -60 209 37 minecraft:iron_ore
execute if score #zs room matches 3 run fill -60 203 28 -60 206 28 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 206 22 -41 207 27 minecraft:iron_ore
execute if score #zs room matches 3 run fill -41 205 25 -41 207 28 minecraft:tuff
execute if score #zs room matches 3 run fill -41 209 34 -41 209 39 minecraft:andesite
execute if score #zs room matches 3 run fill -41 203 32 -41 206 34 minecraft:andesite
execute if score #zs room matches 3 run fill -41 201 37 -41 202 37 minecraft:andesite
execute if score #zs room matches 3 run fill -41 205 23 -41 206 27 minecraft:iron_ore
execute if score #zs room matches 3 run fill -54 202 39 -54 202 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -58 202 39 -56 204 39 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 202 39 -41 203 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 205 39 -58 207 39 minecraft:tuff
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:tuff
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:tuff
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 8 -59 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 8 -49 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 32 -56 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 33 -58 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 34 -59 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 34 -49 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 35 -48 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 37 -48 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 35 -51 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -57 202 35 -51 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 37 -58 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -58 202 37 -58 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 37 -50 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -50 202 37 -50 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 24 -58 207 25 minecraft:deepslate
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 26 -58 207 28 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:tuff
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:deepslate
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 186 12 -54 186 14 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 187 12 -54 188 14 minecraft:lava
execute if score #zs room matches 6 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:deepslate
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:lava
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:deepslate
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:lava
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 positioned -43 201 19 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -44 201 8 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -57 201 11 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 6 positioned -51 202 8 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned -57 203 35 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -49 202 38 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -49 201 11 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 6 positioned -46 201 36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -58 201 21 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -58 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -47 201 11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -56 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -46 201 8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -55 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -55 201 13 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 run setblock -42 203 32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -51 205 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -42 203 35 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -57 203 1 minecraft:wall_torch[facing=south]
return 7
