# The whole arena; option #hzR0 = safe circle (radius, tenths) around the execution position.
# As anything, positioned on the floor point, rotated = aim (pitch ignored). tell = ticks from now
# until the hit is resolved, dmg = % of the boss base hit (0 = it never hits). Units: tenths of a block.
# Nothing is drawn and nothing sounds here: the warning and the strike are the module's own.
# Options: opts_reset (#hzGrp = volley group, see mboss/grp_new; #hzNoDodge 1 = no dodge, no i-frames;
# #hzNoParry 0 / 1 = parryable / not (default -1: hz/np_def: only no-dodge and full-arena hazards; an unparriable
# hazard that can be dodged flashes the warning glint: hz/np_auto, or its module at the tell). Re-aim: hz/aim.
# Call: function rlk:mboss/hz/full {tell:..,dmg:..}
scoreboard players operation #hzR mb = #mbArW10 mb
scoreboard players set #hzK mb 5
$scoreboard players set #hzW mb $(tell)
$scoreboard players set #hzD mb $(dmg)
function rlk:mboss/hz/make
