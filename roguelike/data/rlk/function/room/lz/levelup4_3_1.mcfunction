# 구역 건설 (levelup4_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 34 30 200 35 minecraft:cobblestone
execute if score #zs room matches 2 run fill 25 200 25 29 200 28 minecraft:gravel
execute if score #zs room matches 2 run fill 20 202 31 20 205 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 209 22 20 210 25 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 202 29 20 203 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 201 25 20 202 30 minecraft:iron_ore
execute if score #zs room matches 2 run fill 39 207 27 39 209 29 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 206 27 39 207 30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 204 25 39 205 27 minecraft:cobblestone
execute if score #zs room matches 2 run fill 33 207 20 35 208 20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 39 208 20 39 210 20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 29 207 20 30 207 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 21 201 20 23 202 20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 22 205 39 23 205 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 30 201 39 30 202 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 206 39 27 209 39 minecraft:tuff
execute if score #zs room matches 2 run fill 32 209 39 36 210 39 minecraft:andesite
execute if score #zs room matches 2 run fill 28 209 39 28 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 206 39 23 208 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:tuff
execute if score #zs room matches 2 positioned 25 201 21 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned 21 201 21 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 25 201 36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 25 201 21 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 33 202 37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 38 204 25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 30 203 38 minecraft:wall_torch[facing=north]
return 3
