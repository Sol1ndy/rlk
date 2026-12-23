# Sector/arc: radius r, half-angle a degrees (1..180, 180 = full 360 swing) around the aim; option #hzR0 makes it an arc (inner part safe).
# As anything, positioned on the floor point, rotated = aim (pitch ignored). tell = ticks from now
# until the hit is resolved, dmg = % of the boss base hit (0 = it never hits). Units: tenths of a block.
# Nothing is drawn and nothing sounds here: the warning and the strike are the module's own.
# Options: opts_reset (#hzGrp = volley group, see mboss/grp_new; #hzNoDodge 1 = no dodge, no i-frames;
# #hzNoParry 0 / 1 = parryable / not (default -1: hz/np_def: only no-dodge and full-arena hazards; an unparriable
# hazard that can be dodged flashes the warning glint: hz/np_auto, or its module at the tell). Re-aim: hz/aim.
# Call: function rlk:mboss/hz/sector {r:..,a:..,tell:..,dmg:..}
$scoreboard players set #hzR mb $(r)
$scoreboard players set #hzAng mb $(a)
$execute store result score #hzC mb run data get storage rlk:mboss cos[$(a)]
scoreboard players set #hzK mb 3
$scoreboard players set #hzW mb $(tell)
$scoreboard players set #hzD mb $(dmg)
function rlk:mboss/hz/make
