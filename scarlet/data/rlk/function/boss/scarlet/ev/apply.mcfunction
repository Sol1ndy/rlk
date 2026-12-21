# The grant hook (seq/event at E56, or the reward hook for a cut coda; @s any): once per kill. roguelike/ gave the item /
# the buff here; the scarlet/ pack grants nothing (no items, no buffs).
execute if score #hrEvDone hr matches 1 run return 0
execute unless score #hrEv hr matches 1..2 run function rlk:boss/scarlet/ev/roll
scoreboard players set #hrEvDone hr 1
