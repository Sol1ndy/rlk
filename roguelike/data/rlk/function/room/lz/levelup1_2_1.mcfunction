# 구역 건설 (levelup1_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 32 200 2 35 200 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 28 200 8 32 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 23 200 12 27 200 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 31 200 1 34 200 2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 6 20 202 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 209 13 20 210 16 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 209 11 20 210 15 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 205 3 20 207 7 minecraft:andesite
execute if score #zs room matches 2 run fill 20 203 9 20 203 13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 201 6 20 202 7 minecraft:copper_ore
execute if score #zs room matches 2 run fill 39 203 6 39 203 8 minecraft:copper_ore
execute if score #zs room matches 2 run fill 39 201 3 39 203 5 minecraft:tuff
execute if score #zs room matches 2 run fill 39 203 13 39 205 14 minecraft:andesite
execute if score #zs room matches 2 run fill 39 202 6 39 203 10 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 205 12 39 205 13 minecraft:andesite
execute if score #zs room matches 2 run fill 24 202 0 24 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 29 208 0 33 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill 23 208 0 28 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 23 208 0 25 209 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 27 204 0 30 206 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 36 207 19 37 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 35 201 19 35 202 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 206 19 22 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 26 206 19 30 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 30 203 19 33 206 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:tuff
execute if score #zs room matches 2 positioned 38 201 15 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned 25 201 18 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 38 202 7 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 31 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 22 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 21 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 21 203 12 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 38 204 14 minecraft:wall_torch[facing=west]
return 3
