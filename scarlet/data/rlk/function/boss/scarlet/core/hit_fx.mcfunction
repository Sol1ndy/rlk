# A hit of hers went through (@s = body; not blocked, not parried): a crimson-white cut across the player's body, on the side of the
# camera and clear of the arms, its slant changing from hit to hit (12-22f: until then only the hurt overlay told).
scoreboard players add #hfx hr 1
execute if score #hfx hr matches 4.. run scoreboard players set #hfx hr 0
execute if score #hfx hr matches 0 at @e[tag=rlk_body,limit=1] positioned ~ ~1.1 ~ rotated as @a[tag=player,limit=1] positioned ^ ^ ^-0.9 run function rlk:boss/scarlet/fx/p/hit_cut {roll:52}
execute if score #hfx hr matches 1 at @e[tag=rlk_body,limit=1] positioned ~ ~1.1 ~ rotated as @a[tag=player,limit=1] positioned ^ ^ ^-0.9 run function rlk:boss/scarlet/fx/p/hit_cut {roll:-52}
execute if score #hfx hr matches 2 at @e[tag=rlk_body,limit=1] positioned ~ ~1.1 ~ rotated as @a[tag=player,limit=1] positioned ^ ^ ^-0.9 run function rlk:boss/scarlet/fx/p/hit_cut {roll:22}
execute if score #hfx hr matches 3 at @e[tag=rlk_body,limit=1] positioned ~ ~1.1 ~ rotated as @a[tag=player,limit=1] positioned ^ ^ ^-0.9 run function rlk:boss/scarlet/fx/p/hit_cut {roll:-22}
