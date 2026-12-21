# 구역 건설 (levelup11_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 204 4 40 205 4 minecraft:iron_ore
execute if score #zs room matches 2 run fill 40 210 13 40 210 14 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 207 14 40 209 14 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 203 3 40 205 7 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 11 40 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 59 210 17 59 210 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 201 7 59 201 8 minecraft:andesite
execute if score #zs room matches 2 run fill 59 202 8 59 204 8 minecraft:tuff
execute if score #zs room matches 2 run fill 59 208 0 59 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 54 209 0 55 210 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 49 202 0 53 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 42 202 19 45 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 42 203 19 43 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 54 201 19 55 204 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 57 210 19 59 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 55 204 19 56 204 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 42 201 19 47 202 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 45 201 1 45 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 1 51 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 2 44 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 52 201 2 52 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 5 51 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 1 47 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 46 202 1 47 202 1 minecraft:tuff
execute if score #zs room matches 2 run fill 49 201 1 50 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 49 202 1 50 202 1 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 2 46 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 45 202 2 46 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 2 51 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 50 202 2 51 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 3 45 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 45 202 3 45 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 3 51 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 51 202 3 51 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 4 50 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 46 202 4 50 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 48 201 1 48 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 48 203 1 48 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 47 201 2 47 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 47 203 2 47 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 49 201 2 49 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 49 203 2 49 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 3 46 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 46 203 3 46 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 3 50 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 50 203 3 50 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 1 58 205 1 minecraft:deepslate
execute if score #zs room matches 2 run fill 58 206 1 58 206 1 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 2 58 205 4 minecraft:stone
execute if score #zs room matches 2 run fill 58 206 2 58 206 4 minecraft:tuff
execute if score #zs room matches 2 positioned 54 201 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 47 203 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 41 203 7 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 58 203 8 minecraft:wall_torch[facing=west]
return 3
