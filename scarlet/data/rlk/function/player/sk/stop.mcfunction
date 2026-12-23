# 스킬이 끊긴다 (@s = 플레이어; 넉다운 · 다른 동작 · 연출): 상태와 잠금만 푼다. 보이는 클립은 끊은 쪽이 잇는다
execute if score #sa sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/sa_off
# 뛰어오르다 끊겼으면(라이징 브레이크 3 ~ 11틱) 위로 가던 몸을 세운다: 넘어지는 자세로 더 날아가지 않게
execute if score #id sk matches 6 if score #vy sk matches 1.. run data modify entity @e[tag=rlk_av,limit=1] Motion[1] set value 0.0d
function rlk:player/sk/zero
# 버스트 스킬이 붉게 물들인 몸을 되돌린다
function rlk:char/motion/tint/off
tag @e[tag=rlk_skk] remove rlk_skk
tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
scoreboard players set @s stepT 0
execute if score @s pmMoveLock matches 1 run function rlk:char/motion/control/unlock
