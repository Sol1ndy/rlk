# 누르고 있는 닷지 키의 되풀이 (@s = 플레이어; player/def/key_ev): 닷지도 소리도 없다. 기다리던 것(#dkW)이 있었으면 그것도 되풀이였다
execute if score #dkS cb matches 0 if score #dkP cb matches 4..25 run function rlk:player/def/key_learn
execute if score #dkG cb matches ..1 if score #dkS cb matches ..1 run scoreboard players add #dkS cb 1
execute if score #dkS cb matches 0 run scoreboard players set #dkS cb 1
scoreboard players set #dkW cb 0
