# 구역 건설 (normal13_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 3 200 -37 5 200 -36 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 200 -35 5 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 5 200 -34 8 200 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 209 -40 0 210 -35 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 201 -37 0 204 -34 minecraft:tuff
execute if score #zs room matches 2 run fill 0 208 -25 0 208 -24 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 206 -28 0 206 -27 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 -37 19 206 -35 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 -23 19 210 -22 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 205 -29 19 205 -25 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 201 -38 19 203 -35 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 208 -40 19 210 -37 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -34 19 210 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 206 -40 16 206 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 6 208 -40 9 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 11 209 -40 15 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 207 -40 6 208 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 14 203 -21 14 203 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 5 204 -21 6 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 205 -21 11 206 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill 14 207 -21 19 208 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:tuff
execute if score #zs room matches 2 positioned 4 201 -39 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 15 202 -29 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 15 201 -34 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned 4 201 -23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 10 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 6 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 18 205 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 18 205 -38 minecraft:wall_torch[facing=west]
return 3
