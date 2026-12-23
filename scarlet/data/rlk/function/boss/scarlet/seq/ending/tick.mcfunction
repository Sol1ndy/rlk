# The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).
# Tick (@s = the body; #sq hr 1.. = the clip tick shown this game tick); #sqdone at 1388.
execute if score #sq hr matches 1388.. run scoreboard players set #sqdone hr 1
scoreboard players set @a[tag=player] hudHold 2
execute if score #sq hr matches ..1387 unless score #sq_cx hr matches 1 run function rlk:boss/scarlet/seq/ending/lock
execute if score #sq hr matches 6..100 run return run function rlk:boss/scarlet/seq/ending/kb/6_100
execute if score #sq hr matches 116..176 run return run function rlk:boss/scarlet/seq/ending/kb/116_176
execute if score #sq hr matches 181..287 run return run function rlk:boss/scarlet/seq/ending/kb/181_287
execute if score #sq hr matches 288..425 run return run function rlk:boss/scarlet/seq/ending/kb/288_425
execute if score #sq hr matches 426..443 run return run function rlk:boss/scarlet/seq/ending/kb/426_443
execute if score #sq hr matches 444..461 run return run function rlk:boss/scarlet/seq/ending/kb/444_461
execute if score #sq hr matches 462..980 run return run function rlk:boss/scarlet/seq/ending/kb/462_980
execute if score #sq hr matches 1020..1388 run return run function rlk:boss/scarlet/seq/ending/kb/1020_1388
