# 구역 건설 (normal0_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 -59 8 200 -57 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 200 -53 15 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 13 200 -51 15 200 -49 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 207 -49 0 207 -44 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 201 -47 0 203 -42 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 209 -49 0 210 -45 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 207 -52 0 210 -47 minecraft:tuff
execute if score #zs room matches 2 run fill 19 202 -55 19 204 -52 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -57 19 202 -54 minecraft:tuff
execute if score #zs room matches 2 run fill 19 206 -42 19 208 -42 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 201 -52 19 202 -50 minecraft:coal_ore
execute if score #zs room matches 2 run fill 12 204 -60 17 207 -60 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 14 203 -60 17 204 -60 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 11 203 -60 16 203 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill 14 202 -41 19 204 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 210 -41 17 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 13 204 -41 15 207 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 205 -41 14 207 -41 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -45 14 201 -45 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -44 7 201 -43 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 -44 15 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -42 6 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -44 13 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 8 202 -44 13 202 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -42 7 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -42 7 202 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -59 13 206 -59 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 207 -59 13 207 -59 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -59 11 206 -59 minecraft:stone
execute if score #zs room matches 2 run fill 10 207 -59 11 207 -59 minecraft:tuff
execute if score #zs room matches 2 positioned 7 201 -55 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 17 201 -46 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 14 201 -57 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned 5 201 -45 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 18 201 -53 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 16 201 -57 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 8 203 -43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 4 201 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 8 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 6 203 -59 minecraft:wall_torch[facing=south]
return 3
