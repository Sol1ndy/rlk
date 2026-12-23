# 넉다운(@s = 몸): 등으로 넘어진다. #kd = 남은 틱(이 틱의 core/kd/tick 이 80 으로 만든다). 그로기의 시계 grgT 를 쓰지 않는다: 받는
# 피해가 커지고 균형 게이지가 비었다 차는 것이 딸려 온다. 넉다운에서는 피해가 평소와 같다.
execute if score #pat hr matches 1.. run function rlk:boss/scarlet/core/skc/cut
scoreboard players set #ai_nx hr 0
scoreboard players set #ai_fl hr 0
scoreboard players set #kda hr 0
scoreboard players set #kd hr 81
function rlk:boss/scarlet/rig/play/grog_in
# 바닥에 그리는 고리와 먼지이므로, 공중에서 끊겨 넘어질 때도 그녀 아래의 바닥에서 부른다.
execute at @s positioned ~ 201 ~ run function rlk:player/sk/fx/down
