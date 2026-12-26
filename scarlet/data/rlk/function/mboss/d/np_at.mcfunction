# GENERATED (a table over the enabled entries, like the hook dispatchers of this folder): the warning glint
# (player/def/fx/glint) at the running boss's glint point. @s = the body husk, at it,
# rotated ~ 0. The point is the registry field "glint" [up, forward] in blocks from the body anchor (the chest / head of the
# visible rig at rest; mboss_lib.glint_of: default = 3/4 of the husk height).
execute if score #mbId mb matches 21 positioned ^ ^1.46 ^0 run return run function rlk:player/def/fx/glint
execute if score #mbId mb matches 22 positioned ^ ^1.46 ^0 run return run function rlk:player/def/fx/glint
# (no running registry boss: 2 b over the body)
execute positioned ~ ~2 ~ run function rlk:player/def/fx/glint
