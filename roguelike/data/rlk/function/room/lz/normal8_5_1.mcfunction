# 구역 건설 (normal8_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -46 13 200 -44 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 -46 16 200 -45 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 205 -52 0 208 -52 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 202 -45 0 203 -43 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 209 -54 0 209 -54 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 203 -46 0 205 -44 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 -47 0 207 -45 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 -47 19 208 -44 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 -45 19 208 -42 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 205 -53 19 206 -53 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 201 -50 19 201 -50 minecraft:andesite
execute if score #zs room matches 2 run fill 17 205 -60 17 205 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 201 -60 4 202 -60 minecraft:tuff
execute if score #zs room matches 2 run fill 5 210 -60 8 210 -60 minecraft:andesite
execute if score #zs room matches 2 run fill 10 206 -60 11 206 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill 2 210 -60 3 210 -60 minecraft:coal_ore
execute if score #zs room matches 2 run fill 4 201 -41 7 203 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 208 -41 11 208 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -41 2 202 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -59 5 201 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -57 6 201 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -52 18 201 -51 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -50 15 201 -47 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -47 18 201 -47 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -50 18 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -50 18 202 -48 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -56 9 206 -56 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 207 -56 9 207 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -57 9 206 -57 minecraft:stone
execute if score #zs room matches 2 run fill 8 207 -57 9 207 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 7 186 -45 19 199 -41 minecraft:deepslate
execute if score #zs room matches 3 run fill 8 186 -44 18 186 -42 minecraft:deepslate
execute if score #zs room matches 3 run fill 8 187 -44 18 188 -42 minecraft:lava
execute if score #zs room matches 3 run fill 8 189 -44 18 201 -42 minecraft:air
execute if score #zs room matches 3 positioned 10 201 -59 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned 3 202 -57 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned 4 201 -47 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 10 201 -49 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 16 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 1 203 -54 minecraft:wall_torch[facing=east]
return 4
