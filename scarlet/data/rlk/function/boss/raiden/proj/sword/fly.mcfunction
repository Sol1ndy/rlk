# 날아가는 칼의 한 틱(@s = 그 표식, at 그 자리): 플레이어를 보고, 남은 길을 남은 틱(#fly)으로 나눠 간다(2.4칸까지). 그의 0.9칸 앞까지
execute facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute at @s run function rlk:mboss/mv/local
scoreboard players operation #t rdm = #mbLf mb
scoreboard players remove #t rdm 900
scoreboard players operation #t rdm /= #fly rdm
execute if score #t rdm matches ..199 run scoreboard players set #t rdm 200
execute if score #t rdm matches 2401.. run scoreboard players set #t rdm 2400
execute store result storage rlk:rdm fly.d double 0.001 run scoreboard players get #t rdm
execute at @s run function rlk:boss/raiden/p3/fly with storage rlk:rdm fly
scoreboard players remove #fly rdm 1
