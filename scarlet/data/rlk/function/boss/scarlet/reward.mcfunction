# FN-b reward hook (mboss/sp/reward: @s = the player, not positioned; once per kill after the clear title, before
# F:flow/on_clear; no fight tick any more): the roll / the grant hook the coda did not reach (a /reload while dying), the
# reset. Nothing is given (no items, buffs or levels in this pack).
execute unless score #hrEv hr matches 1..2 run function rlk:boss/scarlet/ev/roll
execute unless score #hrEvDone hr matches 1 run function rlk:boss/scarlet/ev/apply
function rlk:boss/scarlet/ev/reset
