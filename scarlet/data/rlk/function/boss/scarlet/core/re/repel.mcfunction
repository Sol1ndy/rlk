# /reload or a pause in a counter scene: its end state. last: the lethal hit -> the ending; the repel: the HP steps it had not applied
# yet, balance + 3, P2.
execute if score #ph hr matches 10 run function rlk:boss/scarlet/seq/last/cancel
execute if score #ph hr matches 10 run scoreboard players set #sqn hr 0
execute if score #ph hr matches 10 run return run function rlk:boss/scarlet/core/last/end
function rlk:boss/scarlet/seq/repel/cancel
scoreboard players set #sqn hr 0
function rlk:mboss/cine/end
execute if score #sqh hr matches ..0 run function rlk:boss/scarlet/core/hp/pm15
execute if score #sqh hr matches ..1 run function rlk:boss/scarlet/core/hp/pm15
execute if score #sqh hr matches ..2 run function rlk:boss/scarlet/core/hp/pm15
function rlk:boss/scarlet/core/bal/repel
function rlk:boss/scarlet/core/p2/from_repel
