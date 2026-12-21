# 구역 건설 (normal0_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 14 9 200 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 8 200 7 12 200 8 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 200 2 4 200 4 minecraft:gravel
execute if score #zs room matches 2 run fill 0 208 6 0 210 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 210 2 0 210 4 minecraft:tuff
execute if score #zs room matches 2 run fill 0 204 0 0 205 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 6 0 210 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 208 9 0 210 14 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 207 14 19 207 14 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 208 10 19 208 15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 203 14 19 205 16 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 0 5 207 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 204 0 12 204 0 minecraft:tuff
execute if score #zs room matches 2 run fill 8 210 0 12 210 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 5 202 0 10 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 204 19 15 206 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 4 208 19 7 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 203 19 11 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill 14 207 19 15 209 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:tuff
execute if score #zs room matches 2 positioned 17 203 1 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 9 201 16 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 5 201 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 16 202 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 4 201 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 12 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 7 203 18 minecraft:wall_torch[facing=north]
return 3
