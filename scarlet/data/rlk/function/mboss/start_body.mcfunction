# @s = the new body, at @s (start_go, right after the spawn hook): #mbTot = its full max HP; chapter mode: the first
# pool split (cur.phases[0] < 100).
scoreboard players operation #mbTot mb = @s mhpM
scoreboard players set #mbPoolPct mb 100
execute unless score #mbMode mb matches 1 run return 0
execute store result score #t mb run data get storage rlk:mboss cur.phases[0]
execute if score #t mb matches 1..99 store result storage rlk:mboss a.pct int 1 run scoreboard players get #t mb
execute if score #t mb matches 1..99 run function rlk:mboss/repool with storage rlk:mboss a
