# The scripted kill (@s = body): true damage of all the HP she has left (physical number): the kill -> death_start (the ending).
scoreboard players set #mbTrueEl mb 0
scoreboard players operation #mbTrue mb = @s mhpC
function rlk:mboss/true_hit
