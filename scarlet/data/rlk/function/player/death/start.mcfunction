# 사망 연출 시작 (@s = 플레이어; player/die 가 부른다: 체력이 0 이 되었다. dead 1 · curHealth 0 인 뒤)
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
# 하던 것을 끝낸다: 닷지 이동 · 평타 · 선입력 · 잔상 · 걸음(player/dodge/cut). 클립은 사망 동작(pose_on)이 이어 받거나 다음 char/motion/tick 의 dead 줄이, 박자 · 패링 ·
# 넉백 · 휘두르기 · 지도는 예전의 dead 가드(player/def/beat/clock · player/knockback/tick · player/swing/tick · view/map_tick)가 이 틱이나 다음 틱에 끝낸다
# 넉다운으로 누워 있다가 쓰러지면 일어섰다가 무릎 꿇지 않고 누운 채로 끝난다(#dmLie tmp: char/motion/death/on 이 읽는다). 아래 줄이 넉다운을 치우므로 먼저 적어 둔다
scoreboard players set #dmLie tmp 0
execute if score #kd sk matches 2 run scoreboard players set #dmLie tmp 1
function rlk:player/dodge/cut
# 오버 드라이브도 끝난다
function rlk:player/sk/od/clear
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
# 걸려 있던 화면 효과(패링 · 필살기 · 연출)도 사망 연출의 화면 아래에 남지 않게
function rlk:view/post/clear
scoreboard players set @s vBig 3
