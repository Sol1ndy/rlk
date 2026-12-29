# 빈 박이 지났다(@s = 몸): 전의 박자대로 빈 박에도 누른 F 는 막은 F 와 같다. 패링의 쿨타임이 여기서 끝나고(parLk: player/def/press) 다음 박의 F 를 받는다. 쿨타임 안에도 눌러 댄 F(두드리기)는 아니다
execute if score #parX cb matches 1.. run return 0
scoreboard players set #parN cb 0
execute store result score #now cb run time query gametime
scoreboard players operation #now cb -= #btAdj cb
execute as @a[tag=player,limit=1] if score @s parLk > #now cb run scoreboard players operation @s parLk = #now cb
