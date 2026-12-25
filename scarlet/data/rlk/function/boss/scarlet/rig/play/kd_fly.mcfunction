# Play clip kd_fly (26 t) from its tick 0 at the next rig/tick (event e lands on the e-th rig/tick after this call). @s = rig anchor.
scoreboard players set #gl hrRigT 0
execute if score @s hrRigC matches 3 if score @s hrRigT matches 2.. run scoreboard players set #gl hrRigT 1
scoreboard players set @s hrRigC 57
scoreboard players set @s hrRigT -1
