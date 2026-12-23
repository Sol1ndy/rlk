# (매크로 n) 추가타의 유예가 열린다: 지금 틱부터 n 틱. HUD 는 #gr / #grM 만큼의 고리를 그린다
$scoreboard players set #gr sk $(n)
scoreboard players operation #grM sk = #gr sk
scoreboard players operation #n0 sk = #id sk
