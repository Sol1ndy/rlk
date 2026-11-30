# FN-cam, the first held tick (round Y, lane YC): the two living entities of a hold - the boss body (a husk) and the
# avatar (a mannequin) - are invisible, and a spectator sees an invisible living entity as a 15 % ghost drawn with its
# texture. The pack blanks both textures (tools/build_blank_tex.py); a client that does not use those files would draw a
# husk on her and a figure at the avatar's place (magenta / black = the missing texture, purple at that alpha). Not
# relying on the pack: both are shrunk to scale 0.0625 for the hold (a modifier, the base is not written; 12 cm at
# their feet, not drawn beyond a few blocks) and do not glow; the combat effect cards go.
execute as @e[type=minecraft:husk,tag=rlk_mb_body] run attribute @s minecraft:scale modifier add rlk:mb_cam -0.9375 add_multiplied_total
execute as @e[type=minecraft:mannequin,tag=rlk_av] run attribute @s minecraft:scale modifier add rlk:mb_cam -0.9375 add_multiplied_total
execute as @e[type=minecraft:husk,tag=rlk_mb_body] run data merge entity @s {Glowing:0b}
execute as @e[type=minecraft:mannequin,tag=rlk_av] run data merge entity @s {Glowing:0b}
kill @e[tag=rlk_cb_fx,type=!minecraft:mannequin]
