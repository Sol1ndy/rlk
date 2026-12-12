# 구역 건설 (boss0_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 8 -5 200 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 200 5 -17 200 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 200 7 -8 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 5 -20 210 10 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 7 -20 210 7 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 201 15 -20 203 17 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 13 -20 206 18 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 210 11 -1 210 13 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 201 0 -1 201 5 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 12 -1 210 15 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 205 8 -1 206 12 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 202 9 -1 204 13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 12 -1 204 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 209 0 -12 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -5 207 0 -5 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -14 203 0 -12 206 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill -17 208 0 -17 208 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -9 208 0 -5 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill -8 203 0 -8 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 201 19 -12 204 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 209 19 -15 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 201 19 -13 204 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -9 207 19 -8 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -15 201 11 -15 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 12 -16 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 14 -17 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 15 -7 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 16 -7 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 14 -16 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 14 -16 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 15 -15 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 15 -15 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 16 -17 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 16 -17 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 16 -9 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 16 -9 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 7 -16 205 8 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 206 7 -16 206 8 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 14 -18 206 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 207 14 -18 207 17 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 13 -18 206 13 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 13 -18 207 13 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 14 -19 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 14 -19 207 18 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 18 -18 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -18 207 18 -18 207 18 minecraft:tuff
execute if score #zs room matches 2 positioned -18 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -5 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -19 203 3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -6 203 1 minecraft:wall_torch[facing=south]
return 3
