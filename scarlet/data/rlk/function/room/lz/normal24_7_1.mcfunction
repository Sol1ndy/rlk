# 구역 건설 (normal24_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -50 200 -31 -49 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 201 -24 -60 201 -24 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 206 -28 -60 206 -23 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 201 -39 -60 203 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -60 204 -36 -60 206 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 206 -29 -41 207 -24 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 201 -31 -41 201 -29 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 207 -39 -41 207 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 208 -32 -41 208 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -46 204 -40 -44 206 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -58 202 -40 -56 205 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -45 205 -40 -45 206 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -50 205 -40 -48 206 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 210 -21 -57 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -21 -57 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -21 -53 203 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -39 -57 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -39 -50 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -38 -57 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -38 -51 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -37 -56 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -52 201 -37 -52 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -36 -53 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -35 -54 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -25 -47 201 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -46 201 -24 -42 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -48 201 -23 -47 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -39 -52 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -39 -52 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -37 -53 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -55 202 -37 -53 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -23 -49 206 -22 minecraft:deepslate
execute if score #zs room matches 2 run fill -51 207 -23 -49 207 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -36 -56 207 -35 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 -36 -56 208 -35 minecraft:tuff
execute if score #zs room matches 2 positioned -50 202 -39 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -53 203 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -56 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -59 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -42 203 -39 minecraft:wall_torch[facing=west]
return 3
