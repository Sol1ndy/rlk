# 구역 건설 (normal21_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -22 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -49 200 -50 -47 200 -47 minecraft:cobblestone
execute if score #zs room matches 3 run fill -43 200 -53 -40 200 -50 minecraft:gravel
execute if score #zs room matches 3 run fill -41 200 -53 -39 200 -50 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 -44 -60 201 -41 minecraft:andesite
execute if score #zs room matches 3 run fill -60 202 -52 -60 202 -50 minecraft:iron_ore
execute if score #zs room matches 3 run fill -60 202 -49 -60 202 -46 minecraft:deepslate
execute if score #zs room matches 3 run fill -45 201 -60 -41 202 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 206 -60 -60 206 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -53 201 -60 -52 202 -60 minecraft:tuff
execute if score #zs room matches 3 run fill -45 208 -60 -44 208 -60 minecraft:deepslate
execute if score #zs room matches 3 run fill -59 201 -41 -56 201 -41 minecraft:tuff
execute if score #zs room matches 3 run fill -45 205 -41 -43 206 -41 minecraft:deepslate
execute if score #zs room matches 3 run fill -47 209 -41 -43 210 -41 minecraft:andesite
execute if score #zs room matches 3 run fill -43 209 -41 -41 210 -41 minecraft:coal_ore
execute if score #zs room matches 3 run fill -54 210 -41 -51 210 -41 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 201 -48 -21 202 -43 minecraft:tuff
execute if score #zs room matches 3 run fill -21 209 -49 -21 210 -48 minecraft:tuff
execute if score #zs room matches 3 run fill -21 205 -60 -21 207 -60 minecraft:copper_ore
execute if score #zs room matches 3 run fill -21 210 -45 -21 210 -45 minecraft:tuff
execute if score #zs room matches 3 run fill -21 203 -56 -21 203 -52 minecraft:deepslate
execute if score #zs room matches 3 run fill -32 207 -60 -28 209 -60 minecraft:copper_ore
execute if score #zs room matches 3 run fill -36 207 -60 -31 208 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -34 207 -60 -34 210 -60 minecraft:tuff
execute if score #zs room matches 3 run fill -24 206 -60 -21 209 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -31 204 -60 -29 207 -60 minecraft:andesite
execute if score #zs room matches 3 run fill -33 205 -41 -28 205 -41 minecraft:iron_ore
execute if score #zs room matches 3 run fill -26 209 -41 -25 210 -41 minecraft:andesite
execute if score #zs room matches 3 run fill -33 202 -41 -33 203 -41 minecraft:andesite
execute if score #zs room matches 3 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -46 201 -58 -44 201 -58 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -57 -47 201 -57 minecraft:tuff
execute if score #zs room matches 3 run fill -43 201 -57 -42 201 -57 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -56 -48 201 -56 minecraft:tuff
execute if score #zs room matches 3 run fill -42 201 -56 -42 201 -55 minecraft:tuff
execute if score #zs room matches 3 run fill -49 201 -55 -49 201 -53 minecraft:tuff
execute if score #zs room matches 3 run fill -44 201 -55 -43 201 -55 minecraft:tuff
execute if score #zs room matches 3 run fill -41 201 -55 -41 201 -55 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 -54 -45 201 -54 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -53 -48 201 -51 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 -48 -31 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -30 201 -47 -30 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 -46 -59 201 -44 minecraft:tuff
execute if score #zs room matches 3 run fill -35 201 -46 -33 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -41 201 -45 -36 201 -43 minecraft:tuff
execute if score #zs room matches 3 run fill -29 201 -44 -29 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -42 -36 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -28 201 -42 -28 201 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 -57 -44 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -46 202 -57 -44 202 -57 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 -56 -47 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -47 202 -56 -47 202 -55 minecraft:tuff
execute if score #zs room matches 3 run fill -44 201 -56 -43 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -44 202 -56 -43 202 -56 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 -55 -48 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -48 202 -55 -48 202 -54 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 -55 -45 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -46 202 -55 -45 202 -55 minecraft:tuff
execute if score #zs room matches 3 run fill -58 201 -45 -58 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -58 202 -45 -58 202 -45 minecraft:tuff
execute if score #zs room matches 3 run fill -58 201 -46 -58 201 -46 minecraft:deepslate
execute if score #zs room matches 3 run fill -58 202 -46 -58 202 -46 minecraft:tuff
execute if score #zs room matches 3 run fill -58 201 -44 -58 201 -44 minecraft:stone
execute if score #zs room matches 3 run fill -58 202 -44 -58 202 -44 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 -56 -45 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -46 203 -56 -45 203 -56 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 -45 -57 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -57 203 -45 -57 203 -45 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 -46 -57 202 -46 minecraft:deepslate
execute if score #zs room matches 3 run fill -57 203 -46 -57 203 -46 minecraft:tuff
execute if score #zs room matches 3 run fill -57 201 -44 -57 202 -44 minecraft:stone
execute if score #zs room matches 3 run fill -57 203 -44 -57 203 -44 minecraft:tuff
execute if score #zs room matches 3 run fill -56 201 -48 -55 203 -45 minecraft:deepslate
execute if score #zs room matches 3 run fill -56 204 -48 -55 204 -45 minecraft:tuff
execute if score #zs room matches 3 run fill -54 201 -48 -52 203 -42 minecraft:stone
execute if score #zs room matches 3 run fill -54 204 -48 -52 204 -42 minecraft:tuff
execute if score #zs room matches 3 run fill -56 201 -44 -55 203 -42 minecraft:stone
execute if score #zs room matches 3 run fill -56 204 -44 -55 204 -42 minecraft:tuff
execute if score #zs room matches 3 positioned -48 203 -55 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 3 positioned -59 201 -53 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -59 201 -58 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -52 205 -44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -56 201 -53 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -42 201 -58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -42 201 -47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -41 201 -48 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -39 204 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -56 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -59 203 -57 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -22 204 -44 minecraft:wall_torch[facing=west]
return 4
