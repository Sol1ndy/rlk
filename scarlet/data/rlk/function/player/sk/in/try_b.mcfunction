# 기억한 버스트 요청 (@s = 플레이어; player/sk/input, #rq 11 ~ 14): 나갈 수 있으면 지금 나간다. 닷지로 움직이는 중이어도 끊고 나간다(Shift 는 먼저 닷지한다).
# 다른 스킬이 도는 중이거나 공중이면 기다린다(in/wait). Shift 를 누르고 있는 동안은 잊지 않는다
execute if score #shT sk matches 4 if score #md sk matches 2 run scoreboard players operation #rqT sk = #inBf sk
execute if score #id sk matches 1.. run return run function rlk:player/sk/in/wait
execute if score @s pmAirN matches 3.. if entity @e[tag=rlk_av,limit=1] run return run function rlk:player/sk/in/wait
scoreboard players operation #qb sk = #rq sk
scoreboard players remove #qb sk 10
scoreboard players set #rq sk 0
function rlk:player/sk/in/cost_b
execute if score #bu sk < #cst sk run return run function rlk:player/sk/in/deny_b
scoreboard players operation #bu sk -= #cst sk
# 스킬 번호 5 ~ 8
scoreboard players operation #id sk = #qb sk
scoreboard players add #id sk 4
scoreboard players set #st sk 0
function rlk:player/sk/begin
