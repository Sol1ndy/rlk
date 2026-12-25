# Test 44: the ending now (the kill), skipped at its tick 100.
execute unless function rlk:boss/scarlet/core/force run return 0
function rlk:boss/scarlet/test/prep
scoreboard players set #gk hr 2
scoreboard players set #skp hr 100
function rlk:boss/scarlet/core/last/end
