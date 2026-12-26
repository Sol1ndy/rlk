# FN-cam, from rlk:tick right after mboss/main while #mbCam mb is 1 (@s = the tagged player): the player watches the
# live camera (#mbCamId mb 1 = rlk_mb_cam1, 2 = rlk_mb_cam2) in spectator mode.
# No fight any more (the request outlived it): the request is dropped and the player released. Not in a scene of the story (#stCam mb 1: rlk:story/**), which runs without a fight.
execute unless score #mbLive mb matches 1 unless score #stCam mb matches 1 run scoreboard players set #mbCam mb 0
execute unless score #mbLive mb matches 1 unless score #stCam mb matches 1 run return run function rlk:mboss/cam/release
# 개발자 모드에서는 플레이어가 몸이다: 잡지 않고, 잡힌 채로 켰으면 푼다.
execute if score @s devMode matches 1 run return run function rlk:mboss/cam/release
# 12-24e: 그 밖에는 요청이 있는 동안 놓지 않는다. 예전에는 아바타나 비추던 카메라가 한 틱만 없어도 여기서 풀었고, 장면은 그 뒤로 다시 잡지 않았다.
# 아바타가 없으면 다시 만들고(mboss/cam/av; 이미 잡혀 있으면 mboss/world 가 틱마다 카메라와 함께 먼저 본다), 두 카메라 가운데 없는 것은 플레이어가 있는 자리에 다시 만든다:
# 서버는 관전 중인 플레이어를 비추는 카메라의 자리와 방향에 두므로 화면이 그대로 이어지고, 다음 키나 다음 컷부터 모듈의 줄이 새 카메라를 옮긴다.
execute unless entity @s[tag=rlk_mb_camh] run function rlk:mboss/cam/av
execute unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] at @s positioned ^ ^ ^-4 run function rlk:mboss/cam/anew {id:1}
execute unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] at @s positioned ^ ^ ^-4 run function rlk:mboss/cam/anew {id:2}
execute unless entity @s[tag=rlk_mb_camh] run function rlk:mboss/cam/hold_in
# 잡혀 있는 동안 다른 것이 게임 모드를 바꾸면(F3+N · F3+F4 · 명령) 카메라가 풀려 걸어 다닐 수 있다: 관전 모드로 되돌린다. 돌려줄 모드는 잡힐 때 적어 둔 것이다
execute unless entity @s[gamemode=spectator] run gamemode spectator @s
# The game's own player tick runs after every function and ends a spectate while Shift is down (ServerPlayer.tick:
# wantsToStopRiding -> setCamera(self)); right after that it fires the `tick` advancement trigger. Revoking the
# advancement arms it for this tick: its reward mboss/cam/post spectates again in the same server tick.
advancement revoke @s only rlk:mboss/cam_post
# A movement key held (a client that is not on the camera could fly with it): the camera is re-sent for real on the
# first tick and then every fourth tick of the press (mboss/cam/post). F and the burst key are the jump and the sneak input
# (player/key/tick: #kJ, #kN; README 11.8). While the sneak input is held the game itself takes the camera away and post gives it back, every tick.
scoreboard players set #mbCamK mb 0
execute if predicate rlk:in_f run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_b run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_l run scoreboard players set #mbCamK mb 1
execute if predicate rlk:in_r run scoreboard players set #mbCamK mb 1
execute if score #kJ view matches 1 run scoreboard players set #mbCamK mb 1
execute if score #kN view matches 1 run scoreboard players set #mbCamK mb 1
execute if score #mbCamK mb matches 0 run scoreboard players set #mbCamIn mb 0
execute if score #mbCamK mb matches 1 run scoreboard players add #mbCamIn mb 1
execute if score #mbCamIn mb matches 5.. run scoreboard players set #mbCamIn mb 1
execute if score #mbCamIn mb matches 1 unless score #mbCamRe mb matches 1.. run scoreboard players set #mbCamRe mb 1
# (round Y) nothing of the fight stands in a shot: mboss/cam/veil
function rlk:mboss/cam/veil
# `spectate` every tick: it sends nothing while the camera is already that entity; a cut (the other id) switches.
execute if score #mbCamId mb matches 2 run return run spectate @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1]
spectate @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1]
