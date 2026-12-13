# 구역 건설 (levelup10_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 42 200 6 44 200 8 minecraft:deepslate
execute if score #zs room matches 2 run fill 43 200 6 45 200 7 minecraft:gravel
execute if score #zs room matches 2 run fill 40 206 4 40 209 9 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 202 10 40 202 15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 40 204 8 40 204 13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 205 5 59 206 9 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 210 1 59 210 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 205 14 59 208 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 210 2 59 210 7 minecraft:andesite
execute if score #zs room matches 2 run fill 54 208 0 59 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 46 206 0 51 209 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 50 201 0 51 201 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 43 202 0 48 205 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 46 201 0 47 202 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 45 206 19 49 206 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 56 201 19 57 202 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 43 201 11 43 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 12 45 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 14 44 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 15 42 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 10 42 207 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 42 208 10 42 208 13 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 9 42 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 41 208 9 42 208 9 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 10 41 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 41 208 10 41 208 14 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 14 42 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 42 208 14 42 208 14 minecraft:tuff
execute if score #zs room matches 2 positioned 41 201 1 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned 56 201 7 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 55 201 11 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned 46 201 5 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 47 201 14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 53 201 1 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 45 201 5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 54 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 58 204 15 minecraft:wall_torch[facing=west]
return 3
