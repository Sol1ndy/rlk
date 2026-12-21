# From combat/apply after combat/apply_mods (@s = aux with rlk_mb_hit; #dmg #elem #tfm #crit known). #dmg is
# already modified exactly like a hit on the body (the aux's own mres), so a pool sized as a share of the boss's max HP
# (#auxHpPct) breaks in that share
# of the boss's kill time. The module hook may change #dmg or take over completely (#mbAuxDone mb 1); by
# default #dmg comes off the aux's mhpC with a number. Nothing here re-enters combat/apply; a broken aux gets
# rlk_mb_broken and the module acts on it in its tick.
scoreboard players set #hitLanded tmp 1
execute unless entity @s[tag=rlk_mb_broken] run function rlk:mboss/aux_hit2
