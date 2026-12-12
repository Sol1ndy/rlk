# 구역 건설 (levelup5_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -50 200 -10 -46 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill -48 200 -12 -44 200 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 204 -17 -60 206 -15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -60 208 -17 -60 208 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 210 -19 -60 210 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -41 209 -9 -41 210 -6 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -41 207 -19 -41 208 -15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -41 202 -11 -41 204 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 201 -5 -41 203 -2 minecraft:coal_ore
execute if score #zs room matches 2 run fill -50 201 -20 -46 201 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -47 201 -20 -46 202 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -47 205 -20 -44 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -47 203 -20 -42 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -45 208 -20 -45 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -55 204 -1 -50 206 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -19 -58 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -50 201 -19 -50 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -18 -59 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -49 201 -18 -49 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -16 -58 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -50 201 -16 -50 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -15 -51 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -14 -55 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -10 -58 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -9 -59 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -6 -57 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -4 -59 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -3 -58 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -19 -57 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 -19 -57 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -52 201 -19 -51 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -52 202 -19 -51 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -18 -51 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -51 202 -18 -51 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -17 -58 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 202 -17 -58 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -50 201 -17 -50 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -50 202 -17 -50 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -16 -52 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -54 202 -16 -52 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -15 -55 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -15 -55 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -7 -59 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -7 -59 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -6 -58 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 202 -6 -58 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -18 -52 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 203 -18 -52 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -16 -55 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 203 -16 -55 203 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -19 -53 207 -19 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 -19 -53 208 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -48 201 -17 -47 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -48 208 -17 -47 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned -59 202 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -42 201 -15 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -50 203 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -47 201 -5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -47 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -42 203 -3 minecraft:wall_torch[facing=west]
return 3
