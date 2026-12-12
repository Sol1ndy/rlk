# 구역 건설 (normal27_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 -32 35 200 -31 minecraft:cobblestone
execute if score #zs room matches 2 run fill 32 200 -26 33 200 -24 minecraft:gravel
execute if score #zs room matches 2 run fill 20 205 -39 20 205 -35 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 207 -27 20 209 -24 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -35 20 202 -33 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 201 -34 20 201 -29 minecraft:andesite
execute if score #zs room matches 2 run fill 39 210 -39 39 210 -39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 201 -26 39 201 -22 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 208 -35 39 210 -32 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 209 -31 39 210 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill 32 209 -40 35 210 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill 31 202 -40 35 204 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 37 205 -40 39 207 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 22 203 -21 25 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 203 -21 25 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 32 203 -21 37 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:tuff
execute if score #zs room matches 2 positioned 28 203 -39 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 24 201 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 36 201 -26 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned 26 201 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 22 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 36 203 -39 minecraft:wall_torch[facing=south]
return 3
