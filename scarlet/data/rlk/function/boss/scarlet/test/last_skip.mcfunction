# Test 43: the last counter scene now, skipped at its tick 60, then the ending.
execute unless function rlk:boss/scarlet/core/force run return 0
function rlk:boss/scarlet/test/prep
scoreboard players set #gk hr 2
function rlk:boss/scarlet/core/repel/start
scoreboard players set #skp hr 60
