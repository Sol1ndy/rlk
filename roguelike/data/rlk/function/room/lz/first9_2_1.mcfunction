# 구역 건설 (first9_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 10 -26 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 205 2 -40 207 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 207 4 -40 209 8 minecraft:andesite
execute if score #zs room matches 2 run fill -40 206 1 -40 207 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 201 0 -21 202 3 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 207 12 -21 209 17 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 3 -21 203 6 minecraft:iron_ore
execute if score #zs room matches 2 run fill -27 205 0 -27 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -37 203 0 -34 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill -34 208 0 -31 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 206 19 -38 208 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -28 201 19 -23 201 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -36 208 19 -35 209 19 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 16 -33 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 16 -26 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 17 -34 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 17 -26 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 18 -33 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 18 -27 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 16 -28 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -32 202 16 -28 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 17 -33 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -33 202 17 -33 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 17 -27 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -27 202 17 -27 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -40 186 9 -36 199 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 186 10 -37 186 18 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 187 10 -37 188 18 minecraft:lava
execute if score #zs room matches 3 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 positioned -33 201 4 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned -27 202 18 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -22 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -30 201 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -32 201 14 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 run setblock -22 203 16 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -36 203 18 minecraft:wall_torch[facing=north]
return 4
