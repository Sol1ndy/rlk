# 다시 접속 (@s = 플레이어). 시점 엔티티를 새로 (view/fresh)
scoreboard players set @s rlkLeave 0
scoreboard players set #vFresh view 1
execute if entity @s[tag=player] at @s run function rlk:flow/on_join
