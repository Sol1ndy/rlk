# Shift 를 누른 채 2번 칸으로 옮겼다 (player/sk/in/num_s): 왼쪽 Shift 에 지정한 칸(「단축 바 슬롯 2」)이거나 숫자 2 다. Shift 의 칸은 누른 틱에서 두 틱 안에(거의 다 바로 다음 틱에) 온다
# #layS(-3 ~ 3) = Shift 에 칸을 지정했는가: 2 이상 = 했다, -1 이하 = 안 했다, 그 사이 = 모름
# (가)에서는 Shift 의 칸이 8번이라 2번 칸은 늘 숫자다
execute if score #lay sk matches ..-2 run return run scoreboard players set #new sk 2
execute if score #layS sk matches 3.. if score #sT sk matches ..2 run return run function rlk:player/sk/in/learn_s
execute if score #layS sk matches 3.. run return 0
# 한 틱 안에 온 것은 Shift 의 칸이다. 안 한 줄 알았어도 그렇게 본다: 키 설정을 방금 바꾼 뒤의 첫 닷지가 버스트 스킬이 되지 않게
execute if score #sT sk matches ..1 run return run function rlk:player/sk/in/learn_s
# 두 틱째에 온 것은 안 한 줄 알 때만 숫자다
execute if score #sT sk matches 2 if score #layS sk matches 0.. run return run function rlk:player/sk/in/learn_s
execute if score #layS sk matches 1.. run return 0
scoreboard players set #new sk 2
