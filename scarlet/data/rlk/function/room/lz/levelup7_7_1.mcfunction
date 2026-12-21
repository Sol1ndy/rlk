# 구역 건설 (levelup7_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 20 59 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 43 200 31 45 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 40 202 26 40 203 30 minecraft:andesite
execute if score #zs room matches 6 run fill 40 208 31 40 208 33 minecraft:copper_ore
execute if score #zs room matches 7 run fill 40 207 29 40 210 34 minecraft:andesite
execute if score #zs room matches 8 run fill 40 201 21 40 203 25 minecraft:cobblestone
execute if score #zs room matches 8 run fill 40 203 21 40 205 23 minecraft:iron_ore
execute if score #zs room matches 8 run fill 40 207 25 40 209 28 minecraft:deepslate
execute if score #zs room matches 8 run fill 59 208 24 59 209 27 minecraft:andesite
execute if score #zs room matches 8 run fill 59 206 20 59 208 21 minecraft:andesite
execute if score #zs room matches 8 run fill 59 202 30 59 205 35 minecraft:deepslate
execute if score #zs room matches 8 run fill 59 208 22 59 210 27 minecraft:tuff
execute if score #zs room matches 8 run fill 59 204 31 59 204 36 minecraft:deepslate
execute if score #zs room matches 8 run fill 43 208 20 44 209 20 minecraft:coal_ore
execute if score #zs room matches 8 run fill 51 203 20 52 206 20 minecraft:cobblestone
execute if score #zs room matches 8 run fill 51 202 20 54 204 20 minecraft:cobblestone
execute if score #zs room matches 8 run fill 44 206 39 45 208 39 minecraft:cobblestone
execute if score #zs room matches 8 run fill 46 209 39 51 209 39 minecraft:cobblestone
execute if score #zs room matches 8 run fill 41 206 39 43 209 39 minecraft:tuff
execute if score #zs room matches 8 run fill 40 206 39 44 209 39 minecraft:cobblestone
execute if score #zs room matches 8 run fill 43 209 39 44 210 39 minecraft:spruce_planks
execute if score #zs room matches 8 run fill 42 206 39 45 207 39 minecraft:deepslate
execute if score #zs room matches 8 run fill 56 201 30 58 201 38 minecraft:tuff
execute if score #zs room matches 8 run fill 55 201 31 55 201 38 minecraft:tuff
execute if score #zs room matches 8 run fill 41 201 33 43 201 38 minecraft:tuff
execute if score #zs room matches 8 run fill 44 201 34 44 201 38 minecraft:tuff
execute if score #zs room matches 8 run fill 53 201 35 54 201 37 minecraft:tuff
execute if score #zs room matches 8 run fill 54 201 38 54 201 38 minecraft:tuff
execute if score #zs room matches 8 run fill 46 201 37 50 205 38 minecraft:stone
execute if score #zs room matches 8 run fill 46 206 37 50 206 38 minecraft:tuff
execute if score #zs room matches 8 positioned 44 202 35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 57 201 23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 41 202 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 48 201 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 58 204 37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 44 204 38 minecraft:wall_torch[facing=north]
return 9
