# 빈 박이 지났다(@s = 몸): 아무것도 막지 않은 F 의 잠금을 푼다. 누른 틱(parAt)은 그대로다. 그 F 뒤로 또 눌렀으면(#parMl: 연타) 풀지 않는다
execute as @a[tag=player,limit=1] if score @s parHit < @s parAt if score #parMl cb <= @s parAt if score @s parLk > #now cb run scoreboard players operation @s parLk = #now cb
