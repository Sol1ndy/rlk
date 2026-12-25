# 이 틱에 신호가 왔다 (@s = 플레이어; settings/room/hold)
scoreboard players set #wdSt tmp 0
# 새로 누름: 잡고 있지 않고 세 틱 넘게 비어 있었다. 무엇을 눌렀는지는 settings/room/press 가 다섯 틱 동안 본다(시선은 클릭보다 늦게 온다)
execute if score #wdG tmp matches 0 if score #wdGap tmp matches 4.. run scoreboard players set #wdCk tmp 5
# 막 놓은 것으로 보았는데 이어진다: 그 사이에 시선이 움직인 것은 버린다
execute if score #wdG tmp matches 2 run scoreboard players set #wdPy tmp 0
execute if score #wdG tmp matches 2 run scoreboard players set #wdPp tmp 0
execute if score #wdG tmp matches 2 run scoreboard players set #wdG tmp 1
scoreboard players set #wdGap tmp 0
