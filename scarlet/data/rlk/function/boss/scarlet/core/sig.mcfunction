# The sequence signal (@s = body, right after the tick that set it; api.SIG): repel hp1..hp3 -> its HP steps (api.COUNTER_PM
# per mille of mhpM, true damage), rest (a skipped repel) -> the steps left, refill -> shield/arm (the gauge 5/5), empty (last) ->
# her HP bar at 0 from now on (#hp0: the bars hook). Reset to 0.
scoreboard players operation #t hr = #sq_sig hr
scoreboard players set #sq_sig hr 0
execute if score #t hr matches 4 run return run function rlk:boss/scarlet/shield/arm
execute if score #t hr matches 5 run return run scoreboard players set #hp0 hr 1
execute unless score #sqn hr matches 4 run return 0
execute if score #t hr matches 6 run return run function rlk:boss/scarlet/core/hp/rest
scoreboard players add #sqh hr 1
execute if score #t hr matches 1 run return run function rlk:boss/scarlet/core/hp/pm15
execute if score #t hr matches 2 run return run function rlk:boss/scarlet/core/hp/pm15
execute if score #t hr matches 3 run return run function rlk:boss/scarlet/core/hp/pm15
