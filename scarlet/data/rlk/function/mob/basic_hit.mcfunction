# @s = 기본 공격에 맞은 몹, at @s. 보스는 경직·넉백 없음. 세기 #hitSt(경직 틱) · #hitKb(밀림) 는 combat/strike 가 타마다 정한다(load 의 #stunBasic · #kbBasic, 4타는 #stunFin · #kbFin)
execute if entity @s[tag=boss] run return 0
scoreboard players operation @s stunT = #hitSt tmp
execute unless entity @s[tag=boss] if entity @e[tag=rlk_body,limit=1] run function rlk:mob/knock
