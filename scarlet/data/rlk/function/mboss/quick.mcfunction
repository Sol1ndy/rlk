# From mboss/world while #qk opt is 1..: the attacks of a boss run so many percent faster than the ticks written in its tables (diff/apply;
# the user, 12-26: 「보통 난이도의 패턴속도도 +10% 해. 극한은 보통 기준 +10%」). While an attack runs the left-over steps are saved up
# (#mbQkN mb, percent), and when they make a whole one the fight goes one more step in this tick, in the order of mboss/world: glides,
# the body's tick (pattern clock, then the rig), hazards, pulls. So eleven ticks of a pattern pass in ten (극한: 121 in 100), on the same
# ticks every time: the count starts with the attack. The player, the music, the bars, the resting between attacks, groggy, knocked down
# and every scene keep their pace.
# #mbQk mb, set by the module's tick: 1 = an attack runs; 2 = it runs, but the body is hidden and on its way: save up only (a rig that is
# moved and shown within one tick would be seen flying there); 3 = the attack stands still in this tick (a beat of 라이덴's drums that was
# not met perfectly): nothing is saved up, nothing is lost.
execute unless score #mbQk mb matches 1.. run return run scoreboard players set #mbQkN mb 0
execute if score #mbQk mb matches 3 run return 0
execute if score #mbCam mb matches 1 run return 0
scoreboard players operation #mbQkN mb += #qk opt
execute unless score #mbQkN mb matches 100.. run return 0
execute unless score #mbQk mb matches 1 run return 0
# a hazard that struck in this tick may be over after the next step: the second look of the perfect dodge (rlk:tick) comes first
execute if score #dgOpen cb matches 1 run function rlk:mboss/near_all
# not in the tick in which a perfect parry or dodge begins (its hold begins with the pose of the contact), not after the last blow
# of the fight: the step stays saved for the next tick that runs
execute if score #btK cb matches 1.. if score #btA cb matches 0 run return 0
execute unless score #mbSt mb matches 1 run return 0
execute if entity @a[tag=player,scores={dead=1}] run return 0
scoreboard players remove #mbQkN mb 100
execute if score #mbMvOn mb matches 1 run function rlk:mboss/mv/all
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:mboss/body_tick
execute if score #mbHzOn mb matches 1 run function rlk:mboss/hz/all
execute if score #mbPlOn mb matches 1 run function rlk:mboss/pull/all
