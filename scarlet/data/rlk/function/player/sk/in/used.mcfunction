# 명령 하나가 나왔다 (player/sk/input): 그 숫자와 우클릭은 쓴 것이다. 같은 스킬을 또 내려면 우클릭부터 다시 눌러야 한다
scoreboard players operation #lnF sk = #q sk
scoreboard players set #btU sk 1
scoreboard players set #nT sk 999
# 누른 순간의 이동 키(기다렸다가 나가는 스킬의 방향: combat/face)
function rlk:combat/key_mem
