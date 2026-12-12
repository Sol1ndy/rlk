# @s = 플레이어, at @s (매 틱, demonoBuff>0). #demonoInt 틱마다 활성 마법 1회 발동
scoreboard players remove @s demonoBuff 1
scoreboard players operation #dm tmp = @s demonoBuff
scoreboard players operation #dm tmp %= #demonoInt tmp
execute if score #dm tmp matches 0 if score @s demonoType matches 1 run function rlk:items/proc/demono_tentacle
execute if score #dm tmp matches 0 if score @s demonoType matches 2 run function rlk:items/proc/demono_pillar
execute if score #dm tmp matches 0 if score @s demonoType matches 3 run function rlk:items/proc/demono_fireball
# 마법이 남아 있는 동안 아이템 틱을 깨워 둔다(버렸다 다시 주운 뒤에도 이어지도록; items/hook/tick_player)
scoreboard players operation #itAw itv > @s demonoBuff
