# 넘어지는 중이나 누운 사이에 균형이 깨졌다(@s = 몸, bal_on): 자세를 그대로 두고 그로기로 이어 간다. grgT 를 도는 클립에 맞춘다: 넘어지는 중이면
# 끝에서 down 이 이어지고, 누워 있으면 bal_tick 이 down 을 다시 트는 틱이 그 클립의 처음과 겹친다(그로기 81 ~ 120틱). 다시
# 넘어지지 않는 틱은 일어선 뒤부터 센다.
scoreboard players operation @s grgT = #kd hr
execute if score #kd hr matches 69.. run scoreboard players add @s grgT 20
execute if score #kd hr matches ..68 run scoreboard players add @s grgT 40
execute if score #kd hr matches ..40 run scoreboard players add @s grgT 40
scoreboard players set #kd hr 0
scoreboard players set #kdRe hr 240
