# 구역 건설 (normal19_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -42 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -59 -42 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -42 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 -51 -52 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -54 200 -52 -50 200 -51 minecraft:cobblestone
execute if score #zs room matches 2 run fill -46 200 -56 -45 200 -55 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 201 -58 -60 203 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 204 -58 -60 207 -56 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 210 -58 -60 210 -53 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 204 -60 -60 205 -55 minecraft:andesite
execute if score #zs room matches 2 run fill -60 206 -51 -60 208 -47 minecraft:tuff
execute if score #zs room matches 2 run fill -60 202 -60 -60 204 -58 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 207 -45 -41 207 -43 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 208 -46 -41 208 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -41 210 -52 -41 210 -51 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 208 -59 -41 210 -54 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 207 -47 -41 209 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -41 203 -42 -41 204 -42 minecraft:deepslate
execute if score #zs room matches 2 run fill -58 208 -60 -56 210 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -53 202 -60 -50 205 -60 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -43 207 -60 -41 207 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -44 202 -60 -42 204 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -53 204 -60 -48 206 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -46 203 -41 -43 205 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -44 201 -41 -44 201 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -54 206 -41 -51 208 -41 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -53 207 -41 -52 210 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -41 -42 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -59 -42 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -57 201 -59 -53 201 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -58 -56 201 -58 minecraft:tuff
execute if score #zs room matches 2 run fill -53 201 -58 -53 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -57 -57 201 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -55 -54 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -54 -55 201 -48 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -48 -56 201 -47 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -58 -54 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -55 202 -58 -54 202 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -57 -56 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -57 -56 202 -51 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -55 -57 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -55 -57 202 -51 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -55 -55 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -55 202 -55 -55 202 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -50 -58 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -50 -58 202 -49 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -49 -42 206 -49 minecraft:deepslate
execute if score #zs room matches 2 run fill -42 207 -49 -42 207 -49 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -48 -42 206 -45 minecraft:stone
execute if score #zs room matches 2 run fill -42 207 -48 -42 207 -45 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -50 -56 207 -49 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 -50 -56 208 -49 minecraft:tuff
execute if score #zs room matches 2 run fill -51 186 -60 -41 199 -56 minecraft:deepslate
execute if score #zs room matches 3 run fill -50 186 -59 -42 186 -57 minecraft:deepslate
execute if score #zs room matches 3 run fill -50 187 -59 -42 188 -57 minecraft:lava
execute if score #zs room matches 3 run fill -50 189 -59 -42 201 -57 minecraft:air
execute if score #zs room matches 3 positioned -51 201 -56 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned -56 202 -59 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned -45 201 -50 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -47 201 -51 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned -55 201 -42 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -48 201 -58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -50 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock -59 203 -45 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -55 203 -42 minecraft:wall_torch[facing=north]
return 4
