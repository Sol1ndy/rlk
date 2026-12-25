# intro: 풀렸던 화면 되돌리기, the ticks 1..240.
execute if score #sq hr matches 1..12 run return run function rlk:boss/scarlet/seq/intro/r/1_12
execute if score #sq hr matches 13..150 run return run function rlk:boss/scarlet/seq/intro/r/13_150
execute if score #sq hr matches 151..240 run return run function rlk:boss/scarlet/seq/intro/r/151_240
