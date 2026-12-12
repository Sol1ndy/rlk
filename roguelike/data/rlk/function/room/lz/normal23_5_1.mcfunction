# 구역 건설 (normal23_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -46 200 -24 -44 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -56 200 -38 -52 200 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -48 200 -34 -46 200 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 204 -25 -60 206 -23 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 206 -25 -60 207 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -60 206 -37 -60 206 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -60 202 -40 -60 202 -37 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 206 -30 -60 207 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 210 -37 -41 210 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -41 210 -27 -41 210 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -41 202 -27 -41 205 -25 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 208 -23 -41 208 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -47 209 -40 -44 209 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -56 203 -40 -52 204 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -44 208 -40 -42 209 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -57 201 -40 -53 204 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -43 207 -40 -43 207 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -47 201 -40 -44 201 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -50 209 -21 -49 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -59 206 -21 -58 208 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -46 203 -21 -44 205 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 202 -21 -56 203 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill -42 206 -21 -41 206 -21 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -57 201 -39 -57 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -31 -56 201 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -30 -57 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -28 -55 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -26 -55 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -25 -50 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -24 -50 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -23 -57 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -39 -58 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 202 -39 -58 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -34 -57 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 -34 -57 202 -32 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -32 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -32 -58 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -32 -58 202 -31 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -26 -56 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -26 -56 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -25 -55 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -55 202 -25 -55 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -24 -52 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -54 202 -24 -52 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -39 -59 202 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 203 -39 -59 203 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -34 -58 202 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 203 -34 -58 203 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -29 -57 207 -29 minecraft:deepslate
execute if score #zs room matches 2 run fill -57 208 -29 -57 208 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -26 -57 207 -24 minecraft:deepslate
execute if score #zs room matches 2 run fill -57 208 -26 -57 208 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -29 -58 207 -24 minecraft:stone
execute if score #zs room matches 2 run fill -59 208 -29 -58 208 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -28 -57 207 -27 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 -28 -57 208 -27 minecraft:tuff
execute if score #zs room matches 2 positioned -57 202 -37 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -57 203 -32 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -47 201 -22 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 2 positioned -43 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -54 201 -35 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -56 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -53 201 -27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -42 203 -36 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -46 203 -22 minecraft:wall_torch[facing=north]
return 3
