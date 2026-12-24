# 되풀이가 이어지기 시작했다 (@s = 플레이어; player/def/key_re): 띄워 온 마지막 것이 그 누름의 첫 되풀이였으므로, 거기까지의 틱(#dkP)이 이 컴퓨터의 「처음 되풀이까지의 시간」이다.
# Windows 의 네 값 옆이면 그 값으로(한 틱 흔들린다)
scoreboard players operation #dkD cb = #dkP cb
execute if score #dkD cb matches 4..6 run scoreboard players set #dkD cb 5
execute if score #dkD cb matches 9..11 run scoreboard players set #dkD cb 10
execute if score #dkD cb matches 14..16 run scoreboard players set #dkD cb 15
execute if score #dkD cb matches 19..21 run scoreboard players set #dkD cb 20
# 그 첫 되풀이를 새로 누른 것으로 보고 닷지를 기억했으면(player/dash) 없던 일로 한다. 처음 누른 것의 기억(#dgBufT 틱)은 일곱 틱 뒤에는 거의 다 지났다
execute if score #dkP cb matches 7.. run scoreboard players set @s dgBuf 0
