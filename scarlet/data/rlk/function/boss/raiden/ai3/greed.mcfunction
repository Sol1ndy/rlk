# 콤보의 넷째 타가 들어왔다(p3/hit, @s = 몸): 쉬거나 걷는 동안이면 빈손을 편다. 이 타는 그대로 들어가고, 같은 틱의 p3/state 가 시작한다
execute if score #pat rdm matches 1.. run return 0
execute if score #opn rdm matches 1.. run return 0
execute if score #bk rdm matches 1.. run return 0
execute if score #gr3 rdm matches 1.. run return 0
execute if score #lock rdm matches 1.. run return 0
execute if score #rdy rdm matches 1.. run return 0
execute if score #due rdm matches 1.. run return 0
# 비틀거리거나 움찔하는 동안에는 펴지 못한다
execute if score #stg rdm matches 1.. if score #ok rdm matches 97 run return 0
execute if score #stg rdm matches 1.. if score #ok rdm matches 96 run return 0
execute store result score #r rdm run random value 1..100
execute if score #r rdm matches ..60 run scoreboard players set #tu rdm 2
