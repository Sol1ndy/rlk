# @s = boss: may it take balance damage now? Registry bosses: only in the fight state, outside cutscenes and hidden
# bars (scarlet cines), and only while the body is in play - not untargetable (rlk_mb_inv). rlk_bal_hid, set by a module:
# hidden in the middle of an attack whose projectile still flies; the parry of it counts, the groggy waits (boss/ok, pend_on)
execute if entity @s[tag=rlk_mb_body] unless score #mbSt mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbCine mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbBarOff mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body] if score #mbBalOff mb matches 1 run return fail
execute if entity @s[tag=rlk_mb_body,tag=rlk_mb_inv,tag=!rlk_bal_hid] run return fail
execute if entity @s[tag=rlk_mb_dying] run return fail
return 1
