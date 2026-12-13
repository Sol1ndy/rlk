# 구역 건설 (normal20_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -41 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -41 208 38 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 32 -37 200 33 minecraft:gravel
execute if score #zs room matches 3 run fill -53 200 30 -52 200 32 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 208 32 -60 208 32 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 208 32 -60 208 33 minecraft:coal_ore
execute if score #zs room matches 3 run fill -60 204 31 -60 206 36 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -60 208 29 -60 208 34 minecraft:copper_ore
execute if score #zs room matches 3 run fill -55 201 20 -52 204 20 minecraft:tuff
execute if score #zs room matches 3 run fill -54 203 20 -50 204 20 minecraft:tuff
execute if score #zs room matches 3 run fill -46 203 20 -43 203 20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -58 202 39 -53 202 39 minecraft:copper_ore
execute if score #zs room matches 3 run fill -45 201 39 -42 202 39 minecraft:tuff
execute if score #zs room matches 3 run fill -58 205 39 -57 205 39 minecraft:cobblestone
execute if score #zs room matches 3 run fill -59 201 39 -58 204 39 minecraft:andesite
execute if score #zs room matches 3 run fill -21 202 31 -21 204 32 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 209 35 -21 210 37 minecraft:andesite
execute if score #zs room matches 3 run fill -21 210 25 -21 210 25 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -21 203 31 -21 205 32 minecraft:coal_ore
execute if score #zs room matches 3 run fill -21 203 21 -21 204 24 minecraft:tuff
execute if score #zs room matches 3 run fill -38 209 20 -33 210 20 minecraft:tuff
execute if score #zs room matches 3 run fill -32 210 20 -30 210 20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -28 210 20 -25 210 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -38 204 39 -37 207 39 minecraft:copper_ore
execute if score #zs room matches 3 run fill -29 203 39 -24 206 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -38 209 39 -37 210 39 minecraft:tuff
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -41 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 21 -41 210 38 minecraft:air
execute if score #zs room matches 3 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 3 run fill -44 201 21 -44 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 21 -39 201 21 minecraft:tuff
execute if score #zs room matches 3 run fill -23 201 21 -23 201 23 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 22 -39 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 23 -32 201 24 minecraft:tuff
execute if score #zs room matches 3 run fill -33 201 24 -33 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -43 201 25 -40 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 25 -34 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -27 201 25 -26 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 26 -45 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -28 201 26 -28 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 27 -32 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -29 201 27 -29 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 31 -30 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -43 201 21 -41 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -43 202 21 -41 202 24 minecraft:tuff
execute if score #zs room matches 3 run fill -24 201 21 -24 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -24 202 21 -24 202 22 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 22 -40 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -40 202 22 -40 202 24 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 25 -28 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -32 202 25 -28 202 25 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 26 -29 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -32 202 26 -29 202 26 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 27 -30 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -31 202 27 -30 202 30 minecraft:tuff
execute if score #zs room matches 3 run fill -24 201 23 -24 201 23 minecraft:deepslate
execute if score #zs room matches 3 run fill -24 202 23 -24 202 23 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 21 -28 202 21 minecraft:deepslate
execute if score #zs room matches 3 run fill -30 203 21 -28 203 21 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 24 -31 202 24 minecraft:deepslate
execute if score #zs room matches 3 run fill -31 203 24 -31 203 24 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 21 -31 202 23 minecraft:stone
execute if score #zs room matches 3 run fill -31 203 21 -31 203 23 minecraft:tuff
execute if score #zs room matches 3 run fill -27 201 21 -25 202 24 minecraft:stone
execute if score #zs room matches 3 run fill -27 203 21 -25 203 24 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 22 -28 202 24 minecraft:stone
execute if score #zs room matches 3 run fill -30 203 22 -28 203 24 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 28 -52 205 29 minecraft:deepslate
execute if score #zs room matches 3 run fill -52 206 28 -52 206 29 minecraft:tuff
execute if score #zs room matches 3 run fill -51 201 28 -51 205 29 minecraft:stone
execute if score #zs room matches 3 run fill -51 206 28 -51 206 29 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 38 -31 205 38 minecraft:stone
execute if score #zs room matches 3 run fill -36 206 38 -31 206 38 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 34 -30 206 35 minecraft:deepslate
execute if score #zs room matches 3 run fill -30 207 34 -30 207 35 minecraft:tuff
execute if score #zs room matches 3 run fill -31 201 34 -31 206 35 minecraft:stone
execute if score #zs room matches 3 run fill -31 207 34 -31 207 35 minecraft:tuff
execute if score #zs room matches 3 positioned -56 201 30 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 3 positioned -28 203 25 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -22 201 27 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 3 positioned -49 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -55 201 35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -44 201 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -32 201 35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -39 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -49 201 35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -22 203 36 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -22 203 22 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -44 204 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -40 203 38 minecraft:wall_torch[facing=north]
return 4
