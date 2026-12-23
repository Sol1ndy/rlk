# Rectangle: from the execution position forward len, total width w (option #hzBack starts it behind).
# As anything, positioned on the floor point, rotated = aim (pitch ignored). tell = ticks from now
# until the hit is resolved, dmg = % of the boss base hit (0 = it never hits). Units: tenths of a block.
# Nothing is drawn and nothing sounds here: the warning and the strike are the module's own.
# Options: opts_reset (#hzGrp = volley group, see mboss/grp_new; #hzNoDodge 1 = no dodge, no i-frames;
# #hzNoParry 0 / 1 = parryable / not (default -1: hz/np_def: only no-dodge and full-arena hazards; an unparriable
# hazard that can be dodged flashes the warning glint: hz/np_auto, or its module at the tell). Re-aim: hz/aim.
# Call: function rlk:mboss/hz/line {len:..,w:..,tell:..,dmg:..}
$scoreboard players set #hzR mb $(len)
$scoreboard players set #hzHW mb $(w)
scoreboard players set #hzK mb 4
$scoreboard players set #hzW mb $(tell)
$scoreboard players set #hzD mb $(dmg)
function rlk:mboss/hz/make
