# 점프 입력이 막 눌렸다 (@s = 플레이어; player/key/run): F 인가 SPACE 인가
# 새로 누른 맞바꾸기가 같은 틱이나 바로 앞 틱에 왔으면 한 키가 둘을 보낸 것이다: 점프 = F
execute if score #kFt view matches ..1 if score #kWt view matches ..1 run return run function rlk:player/key/one
# 맞바꾸기 없이 왔으면 점프는 다른 키(SPACE)다. 맞바꾸기가 올 수 없는 때(관전 모드 · 쓰러짐 · 손에 팩의 무기가 없음)의 것으로는 배우지 않는다
execute unless entity @s[gamemode=spectator] unless score @s dead matches 1 if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/key/two
# 그래도 점프 = F 라고 보면, 맞바꾸기가 보이지 않은 F 다(서버가 밀려 둘이 한 틱에 오면 서로 되돌린다)
execute unless score #kyL opt matches 1 run return 0
scoreboard players set #kRn view 0
scoreboard players set #kFn view 1
scoreboard players set #kFt view 0
