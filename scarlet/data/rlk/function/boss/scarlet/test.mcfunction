# Hook test {id:N} (as the player, /function rlk:boss/test/pattern {id:N}); the list: test/help.
$scoreboard players set #tst hr $(id)
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/scarlet/test/run
# A command runs after this tick's hook: a clip the test queued gets its rig tick here, as it does when the AI starts a
# pattern inside the hook. Without it her body was one tick behind the pattern clock (the blade's light ran ahead of the blade).
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s if score @s hrRigT matches -1 run function rlk:boss/scarlet/rig/tick
