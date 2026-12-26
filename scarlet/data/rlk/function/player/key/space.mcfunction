# 점프나 웅크리기 입력이 바뀐 틱, 키 설정을 모르는 동안에는 매 틱 (@s = 플레이어; player/key/run): SPACE 를 누르고 있는가. 키 설정을 아직 모르면 컷신에서는 두 키가 모두 SPACE 다(첫 장면들은 처음 누르는 F 보다 먼저 온다)
scoreboard players operation #kSp view = #kS view
scoreboard players set #kS view 0
execute if score #kN view matches 1 if score #kNd view matches 0 run scoreboard players set #kS view 1
execute if score #kJ view matches 1 if score #kyL opt matches 0 run scoreboard players set #kS view 1
execute if score #kJ view matches 1 unless score #kyL opt matches 0..1 if entity @s[tag=rlk_mb_camh] run scoreboard players set #kS view 1
execute if score #kS view matches 1 if score #kSp view matches 0 run scoreboard players set #kSn view 1
scoreboard players operation #kJp view = #kJ view
scoreboard players operation #kNp view = #kN view
