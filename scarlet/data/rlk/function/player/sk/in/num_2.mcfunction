# 버스트 키를 누른 채 2번 칸으로 옮겼다 (player/sk/in/num_s): 왼쪽 Alt 에 지정한 칸(「단축 바 슬롯 2」)이거나 숫자 2 다. 버스트 키의 칸은 누른 틱에서 두 틱 안에(거의 다 바로 다음 틱에) 온다
# #layS(-3 ~ 3) = 버스트 키에 칸을 지정했는가: 2 이상 = 했다, -1 이하 = 안 했다, 그 사이 = 모름
# (가)에서는 버스트 키의 칸이 8번이라 2번 칸은 늘 숫자다
execute if score #lay sk matches ..-2 run return run scoreboard players set #new sk 2
# 같은 누름에서 8번 칸을 거쳐 곧(누르고 있는 키가 되풀이되기 전에) 왔다: 8번이 버스트 키의 칸인 (가)의 숫자 2 다. (나)로 알던 것이면 8번 칸이 이미 숫자 2 로 나갔으므로 아는 것만 줄인다
execute if score #s8 sk matches 1 if score #sT sk matches ..5 unless score #lay sk matches 2.. run scoreboard players set #new sk 2
execute if score #s8 sk matches 1 if score #sT sk matches ..5 run return run function rlk:player/sk/in/learn_a
# 모르는 동안 어느 쪽의 모양인지 가릴 수 없는 것은 세지 않는다(그 한 번은 나가지 않는다): 8번 칸이 버스트 키와 같은 틱에 왔거나, 앞에서부터 8번 칸이었는데 두 틱째에 왔다
execute if score #lay sk matches -1..1 if score #s8 sk matches 2 run return 0
execute if score #lay sk matches -1..1 if score #ixP sk matches 8 if score #s8 sk matches 0 if score #sT sk matches 2 run return 0
execute if score #layS sk matches 3.. if score #sT sk matches ..2 run return run function rlk:player/sk/in/learn_s
execute if score #layS sk matches 3.. run return 0
# 한 틱 안에 온 것은 버스트 키의 칸이다. 안 한 줄 알았어도 그렇게 본다: 키 설정을 방금 바꾼 뒤 버스트 키만 눌렀는데 버스트 스킬이 나가지 않게
execute if score #sT sk matches ..1 run return run function rlk:player/sk/in/learn_s
# 두 틱째에 온 것은 안 한 줄 알 때만 숫자다
execute if score #sT sk matches 2 if score #layS sk matches 0.. run return run function rlk:player/sk/in/learn_s
execute if score #layS sk matches 1.. run return 0
scoreboard players set #new sk 2
