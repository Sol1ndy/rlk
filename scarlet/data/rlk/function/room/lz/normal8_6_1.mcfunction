# 구역 건설 (normal8_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 30 -26 200 32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 210 29 -40 210 30 minecraft:andesite
execute if score #zs room matches 2 run fill -40 204 21 -40 205 21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -21 204 25 -21 204 27 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 204 22 -21 204 23 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -21 208 28 -21 209 29 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 28 -21 202 31 minecraft:andesite
execute if score #zs room matches 2 run fill -29 207 20 -25 210 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -35 204 20 -32 207 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -37 201 20 -33 202 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -36 206 20 -36 209 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -32 206 39 -32 206 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -29 209 39 -24 210 39 minecraft:andesite
execute if score #zs room matches 2 run fill -32 210 39 -31 210 39 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -39 201 21 -36 201 21 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 21 -29 201 21 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 22 -37 201 22 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 22 -28 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 23 -38 201 30 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 25 -37 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 25 -30 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 26 -35 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 21 -31 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -35 202 21 -31 202 24 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 22 -36 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 22 -36 202 22 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 22 -30 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -30 202 22 -30 202 24 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 25 -35 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 25 -35 202 25 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 38 -31 205 38 minecraft:stone
execute if score #zs room matches 2 run fill -36 206 38 -31 206 38 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 23 -36 207 23 minecraft:deepslate
execute if score #zs room matches 2 run fill -36 208 23 -36 208 23 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 23 -37 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -37 208 23 -37 208 24 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 24 -36 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -36 208 24 -36 208 24 minecraft:tuff
execute if score #zs room matches 2 positioned -26 201 23 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -33 203 24 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -38 202 22 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -26 201 25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -36 201 33 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -22 203 35 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -28 203 38 minecraft:wall_torch[facing=north]
return 3
