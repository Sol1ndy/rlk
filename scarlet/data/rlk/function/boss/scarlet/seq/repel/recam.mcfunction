# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# 없어진 카메라가 새로 만들어진 틱 (@s = 보스의 몸; mboss/cam/anew): 지난 두 틱의 카메라 줄을 다시 돌린다. 컷의 카메라는 컷보다 두 틱 먼저 놓이므로, 놓인 뒤에
# 없어졌어도 다음 컷이 제자리에서 열린다. 이번 틱의 줄은 이어서 lock 이 돌린다.
scoreboard players set #mbCamN mb 0
scoreboard players remove #sq hr 2
function rlk:boss/scarlet/seq/repel/cam
scoreboard players add #sq hr 1
function rlk:boss/scarlet/seq/repel/cam
scoreboard players add #sq hr 1
