# 스킬이 적 하나에 닿는다 (@s = 적, at @s). 입력(타격마다 player/sk/hit/end 가 0 으로): #kb 밀림 · #sh 깎는 실드 칸 · #bl 1 = 균형치 한 칸 ·
#   #mk 1 = 표시(rlk_skk) · #dn 1 = 넉다운, 2 = 표시된 적만 넉다운. 끊기 · 넉다운 · 실드의 반응은 combat/apply 안에서: 홍련 = mboss/d/on_hit(모듈), 작은 적 = mob/sk_react
scoreboard players operation #dmg tmp = #dmgBase tmp
scoreboard players operation #skShield tmp = #sh sk
scoreboard players set #skDown tmp 0
execute if score #dn sk matches 1 run scoreboard players set #skDown tmp 1
execute if score #dn sk matches 2 if entity @s[tag=rlk_skk] run scoreboard players set #skDown tmp 1
scoreboard players set #hitLanded tmp 0
scoreboard players set #mobHP tmp 1
function rlk:combat/apply
execute unless score #hitLanded tmp matches 1 run return 0
scoreboard players add #skHit sk 1
execute if score #mk sk matches 1 run tag @s add rlk_skk
execute if score #bl sk matches 1 if score #mobHP tmp matches 1.. run function rlk:bal/hit {n:1}
execute at @s run function rlk:player/sk/fx/hit
