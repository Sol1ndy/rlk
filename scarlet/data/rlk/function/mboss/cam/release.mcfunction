# FN-cam: the hand-back (@s = a player; a no-op unless they carry the hold tag, so it is idempotent). Called by rlk:tick
# when the request has stopped (a sequence's end / cancel / skip to an unlocked state, a pause: death,
# a missing player or body), by mboss/cam/hold (no fight, the developer mode), by cleanup_fight
# (won, cancelled, cleanup, abort, the tests, uninstall), by mboss/init (/reload) and by player/join/rejoin (a player who
# logged out held). 장면이 아직 잠금 구간 안이면 모듈이 다음 틱에 다시 잡고 여기서 걷은 것을 되돌린다
# (tools/mboss_scarlet/seq.py 의 lock · again). Un-spectate, the stored game mode and the hold's attribute modifiers
# back, back to the avatar's place facing the boss, on the F5 seat again; the cinematic actor goes and the avatar shows
# (char/cine/stop, when lane H3's exists). This pack shows no sidebar.
execute unless entity @s[tag=rlk_mb_camh] run return 0
tag @s remove rlk_mb_camh
execute if entity @s[gamemode=spectator] run spectate
execute if entity @s[tag=rlk_mb_cgS] run gamemode survival @s
execute if entity @s[tag=rlk_mb_cgC] run gamemode creative @s
execute unless entity @s[tag=rlk_mb_cgS] unless entity @s[tag=rlk_mb_cgC] run gamemode adventure @s
tag @s remove rlk_mb_cgS
tag @s remove rlk_mb_cgC
attribute @s minecraft:entity_interaction_range modifier remove rlk:mb_cam
attribute @s minecraft:block_interaction_range modifier remove rlk:mb_cam
attribute @s minecraft:scale modifier remove rlk:mb_cam
attribute @s minecraft:camera_distance modifier remove rlk:mb_cam
scoreboard players set #mbCamRe mb 0
function rlk:mboss/cam/unveil
# dead / in the selection space: those own the player's place (as view/teardown)
execute unless score @s dead matches 1 run function rlk:mboss/cam/back
data remove storage rlk:mboss camret
# a post effect of the scene still on (a sequence takes its own off by name at its end: this is the net)
function rlk:view/post/clear
# the moon of the field back to its place (a scene may have moved and scaled it)
function rlk:view/moon/home
function rlk:char/cine/stop
