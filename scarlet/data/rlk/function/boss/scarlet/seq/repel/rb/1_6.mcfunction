# repel: 풀렸던 화면 되돌리기, the ticks 1..6.
execute if score #sq hr matches 1 run return run function rlk:boss/scarlet/seq/repel/r/1
execute if score #sq hr matches 2..6 run return run function rlk:boss/scarlet/seq/repel/r/2_6
