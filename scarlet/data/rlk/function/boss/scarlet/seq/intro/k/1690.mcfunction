# intro: the timeline at #sq 1690 (@s = the body).
function rlk:boss/scarlet/seq/intro/m/set_1690
function rlk:boss/scarlet/seq/intro/m/leap
function rlk:boss/scarlet/fx/snd/leap
playsound minecraft:entity.breeze.jump hostile @a[tag=player] ~ ~ ~ 0.8 0.7 0.27
playsound minecraft:entity.phantom.swoop hostile @a[tag=player] ~ ~ ~ 0.6 0.8 0.2
execute at @a[tag=player,limit=1] run playsound minecraft:item.elytra.flying hostile @a[tag=player] ~ ~ ~ 0.6 1.2 0.2
execute positioned ~ ~0.1 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/dust_ring {r:8}
