# 콤보의 넷째 타가 들어왔다(on_hit, @s = 몸): 쉬거나 걷는 동안이면 창으로 흘리고 옆에서 되받는다. 같은 타의 incoming 이 피해를 0으로 하고, 같은 틱의 core/fight 가 시작한다
execute if score #pat rdm matches 1.. run return 0
execute if score #opn rdm matches 1.. run return 0
execute if score #bk rdm matches 1.. run return 0
execute if score #gr rdm matches 1.. run return 0
execute if score #lock rdm matches 1.. run return 0
# 비틀거리거나 움찔하는 동안에는 흘리지 못한다. 빈틈이 닫히고 자세를 되찾는 동안에는 흘린다: 욕심이란 빈틈이 닫힌 뒤까지 콤보를 이어 넣는 것이다
execute if score #stg rdm matches 1.. if score #ok rdm matches 27 run return 0
execute if score #stg rdm matches 1.. if score #ok rdm matches 26 run return 0
execute store result score #r rdm run random value 1..100
execute if score #r rdm matches ..60 run scoreboard players set #tu rdm 1
