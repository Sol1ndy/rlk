# 키에 무엇이 있었거나 아직 세는 틱 (@s = 플레이어, at @s; player/key/tick)
# #kFt 새로 누른 F 에서 · #kWt 앞의 맞바꾸기에서 지난 틱 · #kWj 1 = 그 맞바꾸기에 점프 입력이 함께 있었다 · #kRn 누르고 있어 되풀이된 맞바꾸기의 수 · #kJp · #kNp 앞 틱의 입력 · #kNd 1 = 눌려 있는 웅크리기는 SPACE 가 아니다
scoreboard players set #kFn view 0
scoreboard players set #kSn view 0
scoreboard players add #kFt view 1
scoreboard players add #kWt view 1
execute if score #kWt view matches 1 if score #kWj view matches 0 if score #kJ view matches 0 run function rlk:player/key/none
execute if score #kW view matches 1 run function rlk:player/key/swap
execute if score #kJ view matches 1 if score #kJp view matches 0 run function rlk:player/key/jump
execute if score #kN view matches 1 if score #kNp view matches 0 run function rlk:player/key/sneak
execute unless score #kJ view = #kJp view run function rlk:player/key/space
execute unless score #kN view = #kNp view run function rlk:player/key/space
execute unless score #kyL opt matches 0..1 run function rlk:player/key/space
# F: 점프도 걸려 있으면 누르고 있음 = 점프 입력(한 틱 먼저 온 맞바꾸기의 틱도)
execute unless score #kyL opt matches 1 run return run function rlk:player/key/old
scoreboard players operation #kF view = #kJ view
execute if score #kFn view matches 1 run scoreboard players set #kF view 1
scoreboard players operation #kH view = #kF view
# 다음 틱에도 볼 것이 있는가: 누른 지 여덟 틱부터는 바뀌는 것만 본다(player/key/swap 이 세는 일곱 틱)
scoreboard players set #kOn view 1
execute if score #kSn view matches 0 if score #kFt view matches 8.. run scoreboard players set #kOn view 0
