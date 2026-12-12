# 구역 건설 (boss2_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 11 8 200 14 minecraft:deepslate
execute if score #zs room matches 2 run fill 13 200 15 17 200 17 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 205 13 0 205 18 minecraft:andesite
execute if score #zs room matches 2 run fill 0 204 18 0 207 18 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 9 0 203 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 9 0 205 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 1 0 209 3 minecraft:andesite
execute if score #zs room matches 2 run fill 0 205 0 0 206 2 minecraft:andesite
execute if score #zs room matches 2 run fill 19 208 12 19 210 17 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 12 19 209 14 minecraft:tuff
execute if score #zs room matches 2 run fill 19 206 10 19 207 15 minecraft:tuff
execute if score #zs room matches 2 run fill 3 205 0 8 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 6 202 0 10 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 6 207 0 9 210 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 7 207 0 8 209 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 4 205 0 6 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 206 19 3 208 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 4 203 19 4 203 19 minecraft:tuff
execute if score #zs room matches 2 run fill 7 210 19 11 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 6 202 19 10 204 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 6 204 19 10 204 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 5 2 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 6 4 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 7 5 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:tuff
execute if score #zs room matches 2 positioned 1 202 7 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 13 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 9 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 7 201 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 16 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 1 204 9 minecraft:wall_torch[facing=east]
return 3
