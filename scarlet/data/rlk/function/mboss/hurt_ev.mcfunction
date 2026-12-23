# @s = the attacker of a mboss/hurt call that reached the player. Landed: #mbHitEv +1. Dodged: mboss/hurt_dodge.
execute if score #dodged tmp matches 1 run return run function rlk:mboss/hurt_dodge
scoreboard players add #mbHitEv mb 1
