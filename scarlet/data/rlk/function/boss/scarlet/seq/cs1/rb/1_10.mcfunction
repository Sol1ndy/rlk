# cs1: 풀렸던 화면 되돌리기, the ticks 1..10.
execute if score #sq hr matches 1 run return run function rlk:boss/scarlet/seq/cs1/r/1
execute if score #sq hr matches 2 run return run function rlk:boss/scarlet/seq/cs1/r/2
execute if score #sq hr matches 3..9 run return run function rlk:boss/scarlet/seq/cs1/r/3_9
execute if score #sq hr matches 10 run return run function rlk:boss/scarlet/seq/cs1/r/10
