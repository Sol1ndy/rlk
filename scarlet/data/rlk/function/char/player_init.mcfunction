function rlk:char/motion/cleanup
# 캐릭터 관련 플레이어 상태 초기화 (@s = 플레이어)
scoreboard players set @s fxT 0
scoreboard players set @s stepT 0
execute if entity @s[tag=rlk_body] run effect clear @s minecraft:invisibility
scoreboard players set @s comboStep 0
scoreboard players set @s atkStep 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s dgBuf 0
# 이전 평타 간격과 휘두르기 느려짐(player/swing)을 바로 끝낸다
scoreboard players set @s atkCD 0
function rlk:player/swing/release
