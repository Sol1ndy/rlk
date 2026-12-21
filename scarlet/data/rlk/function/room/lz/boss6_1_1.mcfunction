# 구역 건설 (boss6_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 2 8 200 4 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 14 13 200 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 200 2 7 200 5 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 202 8 0 205 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 208 9 0 209 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 207 9 0 209 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 4 19 203 8 minecraft:andesite
execute if score #zs room matches 2 run fill 19 208 5 19 208 8 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 203 11 19 206 12 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 209 16 19 210 16 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 210 7 19 210 11 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 15 19 210 15 minecraft:iron_ore
execute if score #zs room matches 2 run fill 16 203 0 16 203 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 205 0 2 206 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 8 208 0 9 208 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 15 208 0 15 209 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 1 203 0 5 204 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 206 0 5 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill 8 206 19 13 206 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 2 210 19 3 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 202 19 4 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill 9 201 19 9 204 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 2 208 19 4 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill 5 203 19 8 204 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 18 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 6 15 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 11 16 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 11 18 206 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 207 11 18 207 13 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 12 17 206 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 17 207 12 17 207 13 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 11 17 206 11 minecraft:stone
execute if score #zs room matches 2 run fill 17 207 11 17 207 11 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 13 4 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 13 4 208 14 minecraft:tuff
execute if score #zs room matches 2 positioned 1 201 18 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned 10 201 1 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 18 202 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 8 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 5 201 1 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 18 204 3 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 1 203 16 minecraft:wall_torch[facing=east]
return 3
