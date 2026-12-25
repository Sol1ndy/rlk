# 놓았다: 원이 되돌아간다
scoreboard players set #spS sk 4
scoreboard players set #spT sk 0
scoreboard players set #spB sk 32
scoreboard players operation #spB sk += #spC sk
scoreboard players set #spC sk 0
function rlk:view/skip/paint
