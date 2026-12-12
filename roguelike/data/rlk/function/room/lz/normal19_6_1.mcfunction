# 구역 건설 (normal19_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -51 200 10 -48 200 11 minecraft:deepslate
execute if score #zs room matches 2 run fill -50 200 17 -49 200 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 210 7 -60 210 8 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 201 4 -60 202 5 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 206 14 -60 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 210 16 -60 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 203 5 -60 205 8 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 209 5 -60 210 9 minecraft:iron_ore
execute if score #zs room matches 2 run fill -41 201 3 -41 204 5 minecraft:andesite
execute if score #zs room matches 2 run fill -41 201 14 -41 201 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 203 5 -41 203 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 207 1 -41 210 4 minecraft:iron_ore
execute if score #zs room matches 2 run fill -41 205 7 -41 207 11 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 202 8 -41 203 12 minecraft:coal_ore
execute if score #zs room matches 2 run fill -54 201 0 -53 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill -55 210 0 -50 210 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -47 202 0 -43 202 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -54 207 0 -49 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -55 201 0 -51 201 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -51 207 0 -47 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill -59 210 19 -54 210 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -53 204 19 -53 206 19 minecraft:tuff
execute if score #zs room matches 2 run fill -52 205 19 -52 205 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill -55 201 19 -51 203 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -59 201 9 -57 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 10 -56 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 11 -56 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 14 -57 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 15 -58 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 10 -58 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 10 -58 202 14 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 11 -57 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 11 -57 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 18 -52 206 18 minecraft:deepslate
execute if score #zs room matches 2 run fill -54 207 18 -52 207 18 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 3 -50 206 4 minecraft:stone
execute if score #zs room matches 2 run fill -51 207 3 -50 207 4 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 18 -51 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -51 207 18 -51 207 18 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 3 -55 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 3 -55 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 4 -57 207 5 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 4 -57 208 5 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 5 -56 207 5 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 5 -56 208 5 minecraft:tuff
execute if score #zs room matches 2 positioned -55 201 12 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -48 201 18 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned -59 201 16 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned -52 201 15 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 2 positioned -53 201 4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -58 201 2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -46 201 15 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -55 201 5 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -50 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -59 204 9 minecraft:wall_torch[facing=east]
return 3
