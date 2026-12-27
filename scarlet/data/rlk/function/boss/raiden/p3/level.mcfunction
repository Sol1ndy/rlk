# #t2 = 최대 체력의 #t 천분율(@s = 몸)
scoreboard players operation #t2 rdm = @s mhpM
scoreboard players operation #t2 rdm *= #t rdm
scoreboard players operation #t2 rdm /= #c1000 rdm
