# The skip input off for good (the window ended, the skip, the sequence's end).
execute if score #skip hr matches ..-1 run return 0
scoreboard players set #skip hr -1
