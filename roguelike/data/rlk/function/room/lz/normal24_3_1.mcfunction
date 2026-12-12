# 구역 건설 (normal24_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -36 200 -34 -33 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -24 200 -41 -22 200 -39 minecraft:deepslate
execute if score #zs room matches 4 run fill -27 200 -34 -26 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -35 200 -54 -32 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -34 200 -28 -32 200 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill -46 200 -43 -43 200 -42 minecraft:deepslate
execute if score #zs room matches 4 run fill -57 200 -48 -56 200 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 200 -59 -23 200 -57 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -49 200 -55 -47 200 -54 minecraft:gravel
execute if score #zs room matches 4 run fill -60 204 -49 -60 204 -48 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 202 -53 -60 204 -51 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 201 -52 -60 202 -49 minecraft:andesite
execute if score #zs room matches 4 run fill -55 207 -60 -50 207 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 201 -60 -60 201 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -45 201 -60 -43 202 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -60 -55 201 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -49 209 -60 -47 210 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 -60 -50 201 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -47 202 -41 -44 204 -41 minecraft:coal_ore
execute if score #zs room matches 4 run fill -45 202 -41 -41 205 -41 minecraft:iron_ore
execute if score #zs room matches 4 run fill -50 208 -41 -49 209 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -21 201 -52 -21 203 -52 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 201 -59 -21 202 -55 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 -49 -21 201 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 201 -49 -21 203 -47 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 201 -54 -21 202 -53 minecraft:andesite
execute if score #zs room matches 4 run fill -34 202 -60 -34 203 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -33 204 -60 -33 204 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -23 202 -60 -22 204 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -29 210 -60 -26 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -25 204 -60 -22 206 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -33 205 -60 -33 207 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -26 -40 202 -22 minecraft:iron_ore
execute if score #zs room matches 4 run fill -40 208 -39 -40 209 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 -39 -40 202 -36 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 204 -38 -40 207 -37 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 204 -24 -21 207 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -22 -21 204 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 208 -35 -21 210 -35 minecraft:andesite
execute if score #zs room matches 4 run fill -40 204 -21 -37 206 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -24 210 -21 -24 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -24 201 -21 -23 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -50 201 -59 -50 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -57 -59 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -47 -35 201 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -46 -37 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 -45 -38 201 -39 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -45 -36 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 -45 -28 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 -44 -28 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -42 -27 201 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -41 -26 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 -40 -25 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -39 -36 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 -39 -30 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 -38 -31 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 -45 -35 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -35 202 -45 -35 202 -39 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 -44 -36 201 -40 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -36 202 -44 -36 202 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 -44 -30 201 -40 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 -44 -30 202 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 -39 -31 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 -39 -31 202 -39 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 -54 -36 205 -53 minecraft:stone
execute if score #zs room matches 4 run fill -37 206 -54 -36 206 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -57 186 -60 -52 199 -50 minecraft:deepslate
execute if score #zs room matches 4 run fill -48 186 -60 -42 199 -56 minecraft:deepslate
execute if score #zs room matches 4 run fill -48 186 -54 -42 199 -48 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 186 -48 -52 199 -41 minecraft:deepslate
execute if score #zs room matches 6 run fill -48 186 -46 -42 199 -41 minecraft:deepslate
execute if score #zs room matches 7 run fill -34 186 -36 -29 199 -30 minecraft:deepslate
execute if score #zs room matches 8 run fill -56 186 -59 -53 186 -51 minecraft:deepslate
execute if score #zs room matches 8 run fill -56 187 -59 -53 188 -51 minecraft:lava
execute if score #zs room matches 8 run fill -56 189 -59 -53 201 -51 minecraft:air
execute if score #zs room matches 8 run fill -47 186 -59 -43 186 -57 minecraft:deepslate
execute if score #zs room matches 8 run fill -47 187 -59 -43 188 -57 minecraft:lava
execute if score #zs room matches 8 run fill -47 189 -59 -43 201 -57 minecraft:air
execute if score #zs room matches 8 run fill -47 186 -53 -43 186 -49 minecraft:deepslate
execute if score #zs room matches 8 run fill -47 187 -53 -43 188 -49 minecraft:lava
execute if score #zs room matches 8 run fill -47 189 -53 -43 201 -49 minecraft:air
execute if score #zs room matches 9 run fill -56 186 -47 -53 186 -42 minecraft:deepslate
execute if score #zs room matches 9 run fill -56 187 -47 -53 188 -42 minecraft:lava
execute if score #zs room matches 9 run fill -56 189 -47 -53 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -47 186 -45 -43 186 -42 minecraft:deepslate
execute if score #zs room matches 9 run fill -47 187 -45 -43 188 -42 minecraft:lava
execute if score #zs room matches 9 run fill -47 189 -45 -43 201 -42 minecraft:air
execute if score #zs room matches 9 run fill -33 186 -35 -30 186 -31 minecraft:deepslate
execute if score #zs room matches 9 run fill -33 187 -35 -30 188 -31 minecraft:lava
execute if score #zs room matches 9 run fill -33 189 -35 -30 201 -31 minecraft:air
execute if score #zs room matches 9 positioned -32 203 -42 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -25 201 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -55 201 -48 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -39 201 -59 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -40 201 -42 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -31 201 -27 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -51 201 -50 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -40 201 -57 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned -36 201 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -35 201 -27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -44 201 -43 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -38 201 -47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -30 201 -50 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -42 201 -50 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -24 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -38 201 -38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -37 201 -49 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 run setblock -41 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -25 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -59 203 -47 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -59 204 -52 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -59 203 -58 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -22 203 -57 minecraft:wall_torch[facing=west]
return 10
