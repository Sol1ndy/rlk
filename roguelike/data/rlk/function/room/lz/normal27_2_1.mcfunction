# 구역 건설 (normal27_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -38 4 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 16 200 -34 18 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 -39 9 200 -36 minecraft:gravel
execute if score #zs room matches 2 run fill 16 200 -34 18 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 201 -28 0 201 -24 minecraft:tuff
execute if score #zs room matches 2 run fill 0 204 -28 0 207 -27 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 -35 0 204 -31 minecraft:andesite
execute if score #zs room matches 2 run fill 0 203 -39 0 204 -37 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 202 -30 0 202 -30 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 -22 19 206 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 -35 19 210 -32 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 -23 19 210 -22 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 204 -32 19 207 -32 minecraft:andesite
execute if score #zs room matches 2 run fill 6 208 -40 6 210 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 3 203 -40 3 205 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 209 -21 9 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 210 -21 11 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 202 -21 3 205 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 9 201 -21 11 202 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -30 2 201 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -29 1 201 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -29 4 201 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -28 5 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -23 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -23 2 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -28 3 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -28 3 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -27 3 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -27 3 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -26 2 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -26 2 202 -24 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -31 4 206 -30 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 -31 4 207 -30 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -22 1 207 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 208 -22 1 208 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -27 1 207 -23 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -27 1 208 -23 minecraft:tuff
execute if score #zs room matches 2 positioned 1 201 -35 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 17 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 18 201 -24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 16 201 -22 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 18 203 -22 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 18 203 -27 minecraft:wall_torch[facing=west]
return 3
