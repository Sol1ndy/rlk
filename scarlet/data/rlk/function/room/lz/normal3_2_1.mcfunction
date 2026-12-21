# 구역 건설 (normal3_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 29 5 200 30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 208 32 0 208 37 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 201 35 0 204 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 205 34 0 207 34 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 33 0 207 34 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 206 32 19 209 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 28 19 210 31 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 31 19 206 35 minecraft:copper_ore
execute if score #zs room matches 2 run fill 5 206 20 7 208 20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 202 20 11 204 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 210 20 12 210 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 203 20 5 204 20 minecraft:andesite
execute if score #zs room matches 2 run fill 10 203 39 12 203 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 207 39 7 207 39 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 39 13 203 39 minecraft:andesite
execute if score #zs room matches 2 run fill 7 208 39 9 210 39 minecraft:tuff
execute if score #zs room matches 2 run fill 9 202 39 9 203 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 5 201 39 10 203 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 26 5 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 27 4 201 27 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 28 2 201 28 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 21 2 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 21 2 202 27 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 26 1 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 26 1 202 27 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 26 3 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 26 3 202 26 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 21 1 202 25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 203 21 1 203 25 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 37 7 205 37 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 206 37 7 206 37 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 38 7 205 38 minecraft:deepslate
execute if score #zs room matches 2 run fill 6 206 38 7 206 38 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 38 5 205 38 minecraft:stone
execute if score #zs room matches 2 run fill 5 206 38 5 206 38 minecraft:tuff
execute if score #zs room matches 2 positioned 3 201 32 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 1 201 30 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 2 positioned 1 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 12 201 28 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 2 205 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 1 203 37 minecraft:wall_torch[facing=east]
return 3
