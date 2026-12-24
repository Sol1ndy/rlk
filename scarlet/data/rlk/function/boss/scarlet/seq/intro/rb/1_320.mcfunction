# intro: 풀렸던 화면 되돌리기, the ticks 1..320.
execute if score #sq hr matches 1..12 run return run function rlk:boss/scarlet/seq/intro/r/1_12
execute if score #sq hr matches 13..110 run return run function rlk:boss/scarlet/seq/intro/r/13_110
execute if score #sq hr matches 111..320 run return run function rlk:boss/scarlet/seq/intro/r/111_320
