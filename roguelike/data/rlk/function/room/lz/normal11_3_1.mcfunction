# 구역 건설 (normal11_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -35 200 -25 -33 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 207 -25 -40 209 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 -40 -40 210 -39 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 206 -35 -40 206 -34 minecraft:iron_ore
execute if score #zs room matches 2 run fill -40 202 -28 -40 203 -27 minecraft:iron_ore
execute if score #zs room matches 2 run fill -40 208 -26 -40 209 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 203 -33 -21 205 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 201 -40 -21 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -29 -21 209 -29 minecraft:andesite
execute if score #zs room matches 2 run fill -38 201 -40 -36 203 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -37 205 -40 -33 207 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -22 204 -40 -21 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -39 201 -40 -38 203 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -25 202 -40 -25 203 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill -34 204 -21 -30 206 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -37 206 -21 -32 209 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 206 -21 -22 206 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -29 203 -21 -27 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -39 -27 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 -39 -22 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 -37 -29 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 -37 -23 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 -36 -27 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 -28 -37 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -24 -39 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 -39 -24 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -26 202 -39 -24 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -27 201 -38 -27 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -27 202 -38 -27 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 -38 -23 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -23 202 -38 -23 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -36 -37 207 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -37 208 -36 -37 208 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -29 -39 207 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -39 208 -29 -39 208 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 -37 -36 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill -37 208 -37 -36 208 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 -36 -36 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -36 208 -36 -36 208 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 -26 -39 207 -25 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -26 -39 208 -25 minecraft:tuff
execute if score #zs room matches 2 positioned -37 201 -31 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -31 201 -36 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -30 201 -34 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -22 201 -24 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -39 204 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -39 203 -38 minecraft:wall_torch[facing=east]
return 3
