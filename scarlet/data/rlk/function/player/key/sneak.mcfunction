# 웅크리기 입력이 막 눌렸다 (@s = 플레이어; player/key/run): 버스트 키이거나(#kyP 1) SPACE 다(0). 다만 닷지 키(「선택한 아이템 떨어뜨리기」)와 함께 왔으면 왼쪽 Shift 에 둘 다 걸려 있는 것이다(#kNd 1).
# 떨어뜨리기는 같은 틱이거나 한 틱 먼저 온다. 누르고 있어 되풀이된 떨어뜨리기(앞의 것에서 세 틱 안)는 그 표시가 아니다: 닷지 키를 누른 채 다른 키를 누른 것이다
scoreboard players set #kNd view 0
# 떨어뜨리기가 오지 않는 관전 모드에서는 앞에 본 것으로 안다(#kyD opt 닷지 키와 함께 온 것이 이어진 수, 2까지)
execute if entity @s[gamemode=spectator] if score #kyD opt matches 2.. run scoreboard players set #kNd view 1
execute if entity @s[gamemode=spectator] run return 0
execute store result score #kT view run time query gametime
scoreboard players operation #kT view -= #dkAt cb
execute if score @s dgKey matches 1.. unless score #kT view matches 0..3 run scoreboard players set #kNd view 1
execute if score @s dgKey matches 0 if score #kT view matches 0..1 unless score #dkG cb matches 0..3 run scoreboard players set #kNd view 1
execute if score #kNd view matches 1 unless score #kyD opt matches 2.. run scoreboard players add #kyD opt 1
execute if score #kNd view matches 1 run return 0
scoreboard players set #kyD opt 0
scoreboard players set #kT view 1
function rlk:player/key/ask_on
