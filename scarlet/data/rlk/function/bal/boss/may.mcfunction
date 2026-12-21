# @s = boss: may it take balance damage now? Registry bosses: only in the fight state, outside cutscenes and hidden
# bars (scarlet cines), and only while the body is in play - not untargetable (rlk_mb_inv: parked for a phase the
# player fights something else in, under the floor, away in the air; review B-09: perfect parries of the creatures'
# shots emptied the parked Apep's gauge)
execute if entity @s[tag=rlk_mb_body] unless score #mbSt mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbCine mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbBarOff mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbBalOff mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body,tag=rlk_mb_inv] run return fail
execute if entity @s[tag=rlk_mb_dying] run return fail
return 1
