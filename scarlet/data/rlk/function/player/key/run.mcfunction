# 키에 무엇이 있었거나 아직 세는 틱 (@s = 플레이어, at @s; player/key/tick)
# #kFt 새로 누른 F 에서 · #kWt 앞의 맞바꾸기에서 · #kPt 달리기 입력이 눌린 데서 지난 틱 · #kI 이 틱에 F 가 눌려 있는가(F 에 걸린 입력: 점프, #kyL 2 면 달리기), #kIp 앞 틱의 것 ·
# #kWj 1 = 앞의 맞바꾸기에 그 입력이 함께 있었다 · #kFe · #kFl 떼는 것을 보지 못한 F(again) · #kRn 누르고 있어 되풀이된 맞바꾸기의 수 · #kJp · #kNp · #kPp 앞 틱의 입력 · #kNd 1 = 눌려 있는 웅크리기는 닷지 키의 것이다 · #kQ 버스트 키인지 SPACE 인지 보는 중인 입력(ask)
scoreboard players set #kFn view 0
scoreboard players set #kSn view 0
scoreboard players add #kFt view 1
scoreboard players add #kWt view 1
scoreboard players add #kPt view 1
scoreboard players operation #kI view = #kJ view
scoreboard players operation #kIp view = #kJp view
execute if score #kyL opt matches 2 run scoreboard players operation #kI view = #kP view
execute if score #kyL opt matches 2 run scoreboard players operation #kIp view = #kPp view
execute if score #kI view matches 0 run scoreboard players set #kFe view 0
execute if score #kWt view matches 1 if score #kWj view matches 0 if score #kI view matches 0 run function rlk:player/key/none
execute if score #kW view matches 1 run function rlk:player/key/swap
execute if score #kP view matches 1 if score #kPp view matches 0 run function rlk:player/key/sprint
execute if score #kJ view matches 1 if score #kJp view matches 0 run function rlk:player/key/jump
execute if score #kN view matches 1 if score #kNp view matches 0 run function rlk:player/key/sneak
execute if score #kQ view matches 1.. run function rlk:player/key/ask
function rlk:player/key/space
# F: 이동 입력도 걸려 있으면 누르고 있음 = 그 입력(한 틱 먼저 온 맞바꾸기의 틱도)
execute unless score #kyL opt matches 1..2 run return run function rlk:player/key/old
scoreboard players operation #kF view = #kJ view
execute if score #kyL opt matches 2 run scoreboard players operation #kF view = #kP view
execute if score #kFn view matches 1 run scoreboard players set #kF view 1
scoreboard players operation #kH view = #kF view
# 다음 틱에도 볼 것이 있는가: 누른 지 여덟 틱부터는 바뀌는 것만 본다(player/key/swap 은 여덟 틱까지만 센다)
scoreboard players set #kOn view 1
execute if score #kSn view matches 0 if score #kFt view matches 8.. if score #kQ view matches 0 run scoreboard players set #kOn view 0
