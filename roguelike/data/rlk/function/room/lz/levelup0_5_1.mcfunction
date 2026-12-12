# 구역 건설 (levelup0_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 4 51 200 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 200 11 44 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 44 200 5 46 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 42 200 11 43 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 210 9 40 210 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 208 8 40 209 9 minecraft:tuff
execute if score #zs room matches 2 run fill 40 210 3 40 210 6 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 203 11 59 203 12 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 201 9 59 201 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 208 18 59 208 18 minecraft:deepslate
execute if score #zs room matches 2 run fill 43 202 0 45 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 47 202 0 51 203 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 50 206 0 53 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 202 0 48 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill 52 210 19 56 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 52 201 19 53 202 19 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 19 45 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 50 207 19 50 209 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 55 201 7 58 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 10 55 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 10 58 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 14 56 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 10 57 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 56 202 10 57 202 11 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 11 58 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 58 202 11 58 202 12 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 12 56 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 56 202 12 56 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 14 57 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 202 14 57 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 18 58 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 58 202 18 58 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 12 57 202 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 203 12 57 203 13 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 13 58 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 58 203 13 58 203 17 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:stone
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:tuff
execute if score #zs room matches 2 positioned 45 201 12 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 41 201 3 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned 43 201 11 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 2 positioned 45 201 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 42 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 51 201 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 41 203 1 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 58 206 14 minecraft:wall_torch[facing=west]
return 3
