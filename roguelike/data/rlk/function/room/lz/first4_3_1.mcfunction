# 구역 건설 (first4_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 3 200 12 6 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 208 1 0 208 1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 14 0 210 14 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 9 0 210 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 10 0 210 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 12 19 205 14 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 202 12 19 205 13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 208 10 19 210 14 minecraft:tuff
execute if score #zs room matches 2 run fill 19 205 8 19 207 10 minecraft:tuff
execute if score #zs room matches 2 run fill 19 204 7 19 205 8 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 205 19 19 208 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 3 207 0 6 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 209 0 18 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 207 0 6 208 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 202 0 9 205 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 15 205 0 17 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 204 19 6 206 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 7 210 19 12 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 1 206 19 4 207 19 minecraft:andesite
execute if score #zs room matches 2 run fill 12 203 19 12 204 19 minecraft:tuff
execute if score #zs room matches 2 run fill 6 208 19 10 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 202 19 15 203 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 1 2 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 1 13 201 2 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 3 13 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 4 6 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 5 12 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 1 11 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 1 11 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 3 10 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 3 10 202 3 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 4 10 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 4 10 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 15 186 0 19 199 12 minecraft:deepslate
execute if score #zs room matches 3 run fill 16 186 1 18 186 11 minecraft:deepslate
execute if score #zs room matches 3 run fill 16 187 1 18 188 11 minecraft:lava
execute if score #zs room matches 3 run fill 16 189 1 18 201 11 minecraft:air
execute if score #zs room matches 3 positioned 6 203 1 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned 15 201 14 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned 17 201 15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 15 201 10 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned 16 201 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 8 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 1 203 14 minecraft:wall_torch[facing=east]
return 4
