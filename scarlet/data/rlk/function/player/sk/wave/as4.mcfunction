# 검기의 타격은 스킬이 풀린 뒤에도 쇼크 웨이브(또는 크로스 웨이브)의 것이다: 맞은 자리의 그림(fx/hit)이 읽는 #id · #st 를 잠깐 바꾼다
scoreboard players operation #idS sk = #id sk
scoreboard players operation #stS sk = #st sk
scoreboard players set #id sk 4
scoreboard players set #st sk 0
execute if entity @s[tag=rlk_sk_w3] run scoreboard players set #st sk 1
