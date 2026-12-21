# 구역 건설 (normal21_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -55 -8 200 -53 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 200 -51 -7 200 -50 minecraft:gravel
execute if score #zs room matches 2 run fill -20 208 -52 -20 210 -50 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 209 -52 -1 210 -48 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 206 -42 -1 209 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 205 -60 -14 206 -60 minecraft:copper_ore
execute if score #zs room matches 2 run fill -6 203 -60 -5 205 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -4 202 -60 -3 205 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 205 -41 -13 205 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 207 -41 -9 207 -41 minecraft:copper_ore
execute if score #zs room matches 2 run fill -16 202 -41 -15 202 -41 minecraft:iron_ore
execute if score #zs room matches 2 run fill -10 201 -41 -8 204 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:tuff
execute if score #zs room matches 2 positioned -2 201 -54 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 2 positioned -13 201 -55 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned -2 201 -46 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned -17 201 -58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -10 201 -50 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -12 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -2 203 -51 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 203 -53 minecraft:wall_torch[facing=west]
return 3
