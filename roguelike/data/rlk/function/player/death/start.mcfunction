# 사망 연출 시작 (@s = 플레이어; player/die 가 부른다: 체력이 0 이 되었고 로노바의 불사의 저주는 되살리지 않았다. dead 1 · curHealth 0 인 뒤)
# 라운드 D(레인 DS, tools/dev/plan/combat/d_brief.md 1 · 4). 플레이어를 죽이지 않는다: dead 1 이라 예전의 모든 dead 가드가 그대로 듣고,
# 그 위에 dthP(단계: 1 쓰러지는 중 · 2 사망 공간 · 3 돌아가는 중) / dthT(체력이 0 이 된 틱에서 센 틱; 3단계는 버튼을 누른 틱부터)가 연출을 돌린다.
# 매 틱은 player/death/tick(rlk:tick 의 한 줄, #dthOn tmp 1 일 때만), 시점은 player/death/view(view/tick 의 한 줄).
scoreboard players set @s dthP 1
scoreboard players set @s dthT 0
scoreboard players set #dthOn tmp 1
scoreboard players set #dthHov tmp 0
scoreboard players set #dthCd tmp 0
function rlk:player/death/cfg
data remove storage rlk:death ret
# 하던 것을 끝낸다: 닷지 이동 · 웅크림 · 잔상(player/dodge/cut), 걸음, 달리기 시야. 클립은 사망 동작(pose_on)이 이어 받거나 다음 char/motion/tick 의 dead 줄이, 박자 · 패링 ·
# 넉백 · 휘두르기 · 지도는 예전의 dead 가드(player/def/beat/clock · player/knockback/tick · player/swing/tick · view/map_tick)가 이 틱이나 다음 틱에 끝낸다
scoreboard players set @s stepT 0
function rlk:player/dodge/cut
execute if score #spr view matches 1 run attribute @s minecraft:movement_speed modifier remove rlk:view_sprint
scoreboard players set #spr view 0
# 로노바가 쓰러져 있는 동안(불사의 저주의 60틱) 온 사망 신호(챕터 보스의 패배 처리 mboss/cb/lose): 그 상태를 접는다
execute if score @s rnDie matches 1.. run function rlk:player/death/rn_cut
# 아이템 선택 공간에 가 있는 동안 온 사망(반응 피해 player/hurt_elem): 선택 공간을 닫고 몸이 있는 자리로
execute if score @s pkMode matches 1.. run function rlk:player/death/pk_cut
# 몸: 맞지도 밀리지도 않게. F5 = 아바타(무적 + 가로 자리 고정 player/death/pin), 개발자 모드 = 플레이어 자신(이동 · 점프 · 밀림 잠금)
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {Invulnerable:1b}
execute if entity @e[tag=rlk_av,limit=1] run function rlk:view/stop_h
execute as @e[tag=rlk_av,limit=1] run function rlk:player/death/pin_set
execute if entity @s[tag=rlk_body] run function rlk:player/death/lock
# 사망 동작(레인 DM 의 계약 함수: 아바타가 없으면 아무것도 하지 않는다) + 낮은 소리 하나
execute at @e[tag=rlk_body,limit=1] run function rlk:player/death/pose_on
execute at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.3 0.55
# 제목 줄은 지금부터 연출의 것: 조준점 · 큰 제목 · 화면 덮개를 지운다(vBig 을 세워 두면 조준점을 보내는 쪽이 쉰다: view/ride_tick · sel_xhair)
title @s clear
scoreboard players set @s vBig 3
