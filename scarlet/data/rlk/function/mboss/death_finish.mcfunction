# @s = body. Once it is gone mboss/main ends the fight (#mbOn 1 -> sp/won: killed).
# hr FN-c: no poof for an entry with "poof": false (its record carries poof:0b; the boss left on its own, not killed)
execute unless data storage rlk:mboss cur{poof:0b} at @s run particle minecraft:poof ~ ~1 ~ 0.6 1 0.6 0.02 30 force @a[tag=player]
# (12-22g: and the game's own death cloud, 20 ticks after the kill, comes up far below)
execute if data storage rlk:mboss cur{poof:0b} at @s run tp @s ~ -250 ~
kill @s
