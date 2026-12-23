# @s = body, at the floor spot core/ground found: there at once, her model with her (S.RIG_NOW).
# 스킬에 끊겼으면(#skf) 미끄러져 내려온다.
execute if score #skf hr matches 1.. run return run function rlk:mboss/mv/glide {t:4}
tp @s ~ ~ ~
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
