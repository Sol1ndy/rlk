# 홍련의 창이 지났다(@s = 몸): 그 박에 함께 누른 F 는 막은 F 와 같다. 패링의 쿨타임이 여기서 끝나고(parLk: player/def/press) 다음 F 를 받는다. 이 사이에 둘 이상 눌렀으면(#parF cb: 두드리기) 아니다
execute if score #parF cb matches 2.. run return run scoreboard players set #parF cb 0
scoreboard players set #parF cb 0
scoreboard players set #parB cb 0
scoreboard players set #parN cb 0
execute store result score #now cb run time query gametime
scoreboard players operation #now cb -= #btAdj cb
execute as @a[tag=player,limit=1] if score @s parLk > #now cb run scoreboard players operation @s parLk = #now cb
