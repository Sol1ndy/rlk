# Test 42: the repel now, skipped at its tick 60.
execute unless function rlk:boss/scarlet/core/force run return 0
function rlk:boss/scarlet/test/prep
scoreboard players set #gk hr 1
function rlk:boss/scarlet/core/repel/start
scoreboard players set #skp hr 60
