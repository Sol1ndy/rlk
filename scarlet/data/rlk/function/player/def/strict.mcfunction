# @s = 플레이어 (player/def/press: 둘 잇달아 헛누른 뒤에 이어 누른 F 와 쿨타임 안에 둘 넘게 두드리다 들어온 F, 보스전). 막은 수로 해냈는지를 가리는 곳에서는 이 F 가 1단계로만 막는다(#parM cb 1: player/def/judge2). 두드려서는 넘기지 못한다
# 홍련의 연격 둘(#ph hr 4 · 9: 퍼펙트 다섯이면 해낸다)
execute if score #mbId mb matches 21 if score #ph hr matches 4 run scoreboard players set #parM cb 1
execute if score #mbId mb matches 21 if score #ph hr matches 9 run scoreboard players set #parM cb 1
# 라이덴의 사라지는 박자(#ph rdm 7: 2단계보다 나은 막기로 박을 모두 막으면 해낸다). 빈 박에 하나씩 누른 F 는 세지 않는다(boss/raiden/fade/free)
execute if score #mbId mb matches 22 if score #ph rdm matches 7 run scoreboard players set #parM cb 1
