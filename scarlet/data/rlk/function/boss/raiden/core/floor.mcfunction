# 1페이즈의 바닥: 최대 체력의 60%. 넘치는 피해는 틀이 버린다
scoreboard players operation #floor rdm = @s mhpM
scoreboard players set #t rdm 600
scoreboard players operation #floor rdm *= #t rdm
scoreboard players operation #floor rdm /= #c1000 rdm
scoreboard players operation #mbFloor mb = #floor rdm
