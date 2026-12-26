# SPACE 와 버스트 키를 누르고 있는가 (@s = 플레이어; player/key/run)
scoreboard players operation #kSp view = #kS view
scoreboard players set #kS view 0
scoreboard players set #kB view 0
execute if score #kJ view matches 1 if score #kyL opt matches 0 run scoreboard players set #kS view 1
execute if score #kJ view matches 1 if score #kyL opt matches 2 run scoreboard players set #kS view 1
execute if score #kN view matches 1 run function rlk:player/key/space_n
execute if score #kP view matches 1 unless score #kyL opt matches 2 run function rlk:player/key/space_p
# 키 설정을 아직 모르면 컷신에서는 모두 SPACE 다(첫 장면들은 처음 누르는 F 보다 먼저 온다)
execute if entity @s[tag=rlk_mb_camh] if score #kJ view matches 1 unless score #kyL opt matches 0..2 run scoreboard players set #kS view 1
execute if entity @s[tag=rlk_mb_camh] if score #kP view matches 1 unless score #kyP opt matches 0..1 run scoreboard players set #kS view 1
# 이 틱에 알아낸 SPACE(ask_same)
execute if score #kSl view matches 1 run scoreboard players set #kS view 1
scoreboard players set #kSl view 0
execute if score #kS view matches 1 if score #kSp view matches 0 run scoreboard players set #kSn view 1
scoreboard players operation #kJp view = #kJ view
scoreboard players operation #kNp view = #kN view
scoreboard players operation #kPp view = #kP view
