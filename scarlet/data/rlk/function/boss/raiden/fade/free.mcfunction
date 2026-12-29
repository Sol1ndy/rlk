# 빈 박이 지났다(@s = 몸): 전의 박자대로 빈 박에도 누른 F 는 연타로 세지 않는다(#parN cb: player/def/press). 한 박에 두 번 넘게 누른 것은 그대로 센다
execute if score #parN cb matches 1 run scoreboard players set #parN cb 0
