# 구역 건설 (levelup7_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 36 200 50 38 200 53 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 25 200 55 27 200 56 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 205 57 20 205 59 minecraft:tuff
execute if score #zs room matches 2 run fill 20 203 53 20 206 57 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 208 43 39 210 45 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 208 47 39 210 47 minecraft:andesite
execute if score #zs room matches 2 run fill 23 209 40 23 209 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 30 208 40 32 210 40 minecraft:copper_ore
execute if score #zs room matches 2 run fill 21 205 40 25 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 31 201 59 34 201 59 minecraft:iron_ore
execute if score #zs room matches 2 run fill 22 210 59 27 210 59 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 23 201 42 23 201 49 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 43 22 201 49 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 46 25 201 49 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 47 21 201 49 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 44 21 206 46 minecraft:deepslate
execute if score #zs room matches 2 run fill 21 207 44 21 207 46 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 43 21 206 43 minecraft:stone
execute if score #zs room matches 2 run fill 21 207 43 21 207 43 minecraft:tuff
execute if score #zs room matches 2 run fill 20 186 51 25 199 57 minecraft:deepslate
execute if score #zs room matches 3 run fill 21 186 52 24 186 56 minecraft:deepslate
execute if score #zs room matches 3 run fill 21 187 52 24 188 56 minecraft:lava
execute if score #zs room matches 3 run fill 21 189 52 24 201 56 minecraft:air
execute if score #zs room matches 3 positioned 24 202 48 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned 32 201 56 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned 31 201 47 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 36 201 50 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 34 201 57 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock 27 203 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 22 203 58 minecraft:wall_torch[facing=north]
return 4
