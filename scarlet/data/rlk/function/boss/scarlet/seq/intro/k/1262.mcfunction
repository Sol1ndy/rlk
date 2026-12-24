# intro: the timeline at #sq 1262 (@s = the body).
function rlk:boss/scarlet/seq/intro/m/set_1262
stopsound @a[tag=player] * minecraft:item.elytra.flying
execute positioned ~ ~0.1 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/dust_ring {r:9}
function rlk:boss/scarlet/fx/snd/land_far
playsound minecraft:entity.generic.big_fall hostile @a[tag=player] ~ ~ ~ 1 0.7 0.33
playsound minecraft:block.grass.break hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
playsound minecraft:block.grass.break hostile @a[tag=player] ~ ~ ~ 0.8 0.8 0.27
