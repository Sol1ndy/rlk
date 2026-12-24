# last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the sword; the bar empty at 97; locked 0-140, the bars on; the ending follows on the same stage.
# 장면의 배우가 없는 틱 (@s = 보스의 몸; 잠금이 풀리면 mboss/cam/release 가 배우도 치운다): 이 틱의 자리와 모습으로 다시 세운다(p/<틱>). 이어지는
# char/cine/tick 이 이번 틱의 자세로 맞춘다.
execute if score #sq hr matches 1..37 run return run function rlk:boss/scarlet/seq/last/p/1_37
execute if score #sq hr matches 38..62 run return run function rlk:boss/scarlet/seq/last/p/38_62
execute if score #sq hr matches 63..125 run return run function rlk:boss/scarlet/seq/last/p/63_125
execute if score #sq hr matches 126..140 run return run function rlk:boss/scarlet/seq/last/p/126_140
