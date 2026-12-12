# 구역 건설 (levelup4_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 45 200 44 47 200 46 minecraft:cobblestone
execute if score #zs room matches 2 run fill 56 200 47 57 200 50 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 43 200 45 46 200 48 minecraft:gravel
execute if score #zs room matches 2 run fill 47 200 50 51 200 53 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 203 49 40 203 52 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 209 51 40 210 51 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 203 47 40 204 49 minecraft:copper_ore
execute if score #zs room matches 2 run fill 59 208 47 59 210 50 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 206 53 59 209 55 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 203 44 59 204 49 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 205 57 59 206 59 minecraft:tuff
execute if score #zs room matches 2 run fill 47 208 40 47 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 59 204 40 59 206 40 minecraft:tuff
execute if score #zs room matches 2 run fill 46 210 40 47 210 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 203 40 42 206 40 minecraft:tuff
execute if score #zs room matches 2 run fill 50 202 59 52 204 59 minecraft:deepslate
execute if score #zs room matches 2 run fill 41 207 59 44 208 59 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 41 201 52 42 201 53 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 54 44 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 54 56 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 55 54 201 57 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 55 57 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 58 44 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 58 54 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 54 42 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 54 42 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 55 43 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 43 202 55 43 202 58 minecraft:tuff
execute if score #zs room matches 2 positioned 41 201 45 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 47 202 55 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 52 201 54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 52 201 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 47 201 41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 57 201 49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 44 204 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 58 203 56 minecraft:wall_torch[facing=west]
return 3
