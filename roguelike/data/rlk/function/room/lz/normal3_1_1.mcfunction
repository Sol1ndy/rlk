# 구역 건설 (normal3_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 12 200 9 13 200 12 minecraft:gravel
execute if score #zs room matches 2 run fill 0 206 12 0 206 14 minecraft:andesite
execute if score #zs room matches 2 run fill 0 208 9 0 210 14 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 7 0 202 12 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 204 6 19 204 6 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 13 19 210 16 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 6 19 210 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 203 0 12 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 201 0 5 203 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 15 210 0 16 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 12 207 19 16 210 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 6 210 19 11 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 12 208 19 13 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill 11 203 19 15 203 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 16 206 19 19 207 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 11 5 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 12 1 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 12 5 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 13 4 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 14 3 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 12 4 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 12 4 202 12 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 13 3 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 13 3 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 14 2 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 14 2 202 14 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 15 2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 15 2 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 15 1 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 203 15 1 203 18 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 8 4 205 9 minecraft:stone
execute if score #zs room matches 2 run fill 3 206 8 4 206 9 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 3 1 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 208 3 1 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 4 1 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 4 1 208 5 minecraft:tuff
execute if score #zs room matches 2 positioned 5 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 9 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 14 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 12 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 14 205 1 minecraft:wall_torch[facing=south]
return 3
