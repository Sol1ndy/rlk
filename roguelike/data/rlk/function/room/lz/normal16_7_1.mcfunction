# 구역 건설 (normal16_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -60 59 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -59 58 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 52 200 -52 56 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 46 200 -58 48 200 -56 minecraft:cobblestone
execute if score #zs room matches 6 run fill 52 200 -43 53 200 -42 minecraft:gravel
execute if score #zs room matches 7 run fill 40 204 -54 40 204 -49 minecraft:coal_ore
execute if score #zs room matches 7 run fill 40 209 -57 40 210 -53 minecraft:iron_ore
execute if score #zs room matches 7 run fill 40 210 -52 40 210 -47 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 59 202 -46 59 203 -42 minecraft:cobblestone
execute if score #zs room matches 7 run fill 59 201 -43 59 202 -41 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 59 210 -47 59 210 -44 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 49 202 -60 49 204 -60 minecraft:coal_ore
execute if score #zs room matches 7 run fill 43 204 -60 48 206 -60 minecraft:copper_ore
execute if score #zs room matches 7 run fill 42 201 -60 47 203 -60 minecraft:tuff
execute if score #zs room matches 7 run fill 43 202 -60 45 203 -60 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 -60 54 202 -60 minecraft:coal_ore
execute if score #zs room matches 7 run fill 50 206 -60 50 209 -60 minecraft:cobblestone
execute if score #zs room matches 7 run fill 51 206 -41 53 207 -41 minecraft:spruce_planks
execute if score #zs room matches 7 run fill 45 206 -41 46 207 -41 minecraft:copper_ore
execute if score #zs room matches 7 run fill 49 205 -41 50 205 -41 minecraft:andesite
execute if score #zs room matches 7 run fill 51 201 -59 51 201 -58 minecraft:tuff
execute if score #zs room matches 7 run fill 52 201 -58 52 201 -56 minecraft:tuff
execute if score #zs room matches 7 run fill 53 201 -56 54 201 -56 minecraft:tuff
execute if score #zs room matches 7 run fill 55 201 -55 55 201 -54 minecraft:tuff
execute if score #zs room matches 7 run fill 56 201 -54 56 201 -53 minecraft:tuff
execute if score #zs room matches 7 run fill 58 201 -54 58 201 -53 minecraft:tuff
execute if score #zs room matches 7 run fill 57 201 -53 57 201 -53 minecraft:tuff
execute if score #zs room matches 7 run fill 52 201 -59 53 201 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 52 202 -59 53 202 -59 minecraft:tuff
execute if score #zs room matches 7 run fill 53 201 -58 53 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 53 202 -58 53 202 -57 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 -57 54 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 54 202 -57 54 202 -57 minecraft:tuff
execute if score #zs room matches 7 run fill 55 201 -56 55 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 55 202 -56 55 202 -56 minecraft:tuff
execute if score #zs room matches 7 run fill 56 201 -55 58 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 56 202 -55 58 202 -55 minecraft:tuff
execute if score #zs room matches 7 run fill 57 201 -54 57 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 57 202 -54 57 202 -54 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 -59 58 202 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 54 203 -59 58 203 -58 minecraft:tuff
execute if score #zs room matches 7 run fill 55 201 -57 58 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 55 203 -57 58 203 -57 minecraft:tuff
execute if score #zs room matches 7 run fill 56 201 -56 58 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 56 203 -56 58 203 -56 minecraft:tuff
execute if score #zs room matches 7 run fill 41 201 -52 41 207 -49 minecraft:deepslate
execute if score #zs room matches 7 run fill 41 208 -52 41 208 -49 minecraft:tuff
execute if score #zs room matches 7 run fill 41 201 -54 41 207 -53 minecraft:stone
execute if score #zs room matches 7 run fill 41 208 -54 41 208 -53 minecraft:tuff
execute if score #zs room matches 7 positioned 58 201 -50 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 56 201 -46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 51 201 -49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 51 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 44 201 -55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 run setblock 58 203 -49 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 53 205 -59 minecraft:wall_torch[facing=south]
return 8
