execute if score @s rdCam matches 1 run return run function rlk:boss/raiden/camera/hold
# 서버 시작·/reload 뒤 첫 틱: 지난 접속에서 남은 아바타·받침을 정리하고 새로 만든다(개발자 모드를 켰다 끈 것과 같은 효과)
execute if score #vFresh view matches 1 run function rlk:view/fresh
# 시점 시스템 매 틱 (@s = 플레이어). player/tick 보다 먼저 실행된다
# 큰 제목(vBig = 제목 줄을 쓰는 남은 틱)은 모든 상태(F5 · 개발자 모드 · 지도 · 선택 공간 · 사망)에서 틱마다 준다. 읽는 곳: F5 조준점
# (ride_tick · sel_xhair: 이 줄 뒤에 읽음), 화무십일홍의 화면 가장자리 어둠(items/proc/hw_slash_q), 중간보스 덮개의 멈춤 정리(fieldgen · butterfly pause)
# 큰 제목이 끝나는 틱(1 → 0)에는 F5 조준점을 바로 다시 보내게 한다(ride_tick · sel_xhair 의 10틱 셈 #xh view 를 9 로: 같은 틱의 뒤쪽에서
# 0 이 되어 view/xhair). 패링 · 닷지 덮개가 끝날 때마다 조준점이 최대 9틱 늦게 돌아오던 것을 없앤다(리뷰 A-09)
execute if score @s vBig matches 1 run scoreboard players set #xh view 9
execute if score @s vBig matches 1.. run scoreboard players remove @s vBig 1
# 지도 클릭 잠금/길게 누름 판정
execute if score @s vMapH matches 1.. run scoreboard players remove @s vMapH 1
execute if score @s vMapL matches 1.. run scoreboard players remove @s vMapL 1
execute if score @s vMapR matches 1.. run scoreboard players remove @s vMapR 1
# G 메뉴(빠른 동작 대화창)의 버튼
scoreboard players enable @s rlkMenu
execute if score @s rlkMenu matches 1.. run function rlk:view/menu_do
function rlk:view/burst_camera_tick
# 연출 카메라 잠금(FN-cam, mboss/cam/hold: 태그 rlk_mb_camh, 관전 모드로 카메라 거치대를 보는 중): 아바타 이동 · 조준 · 받침 다시 태우기를
# 쉰다(아바타는 그 자리에 남고, 풀릴 때 mboss/cam/release 가 플레이어를 아바타 자리로 돌려 다시 태움)
execute if entity @s[tag=rlk_mb_camh] run return 0
execute if score @s vMap matches 1 run return run function rlk:view/map_tick
# 시점은 F5 위쪽 시점 하나(1인칭 · 숄더뷰는 11-10 에 없앰). 개발자 모드만 아바타 없이 플레이어가 몸(view/fps_tick)
scoreboard players set #eff view 0
execute unless score @s devMode matches 1 run scoreboard players set #eff view 1
execute if score #eff view matches 0 run return run function rlk:view/fps_tick
# round D (레인 DS): 사망 연출 중(dthP 1~)의 시점은 player/death/view — 쓰러지는 동안은 받침에 그대로, 사망 공간에서는 받침 없이 조준점만
execute if score @s dthP matches 1.. run return run function rlk:player/death/view
# 죽어 있는 동안 / 아이템 선택 공간에 있는 동안은 쉰다(아바타는 그 자리에 남음)
execute if score @s dead matches 1 run return run function rlk:view/hold
execute if score @s pkMode matches 1.. run return run function rlk:view/hold
execute unless entity @e[tag=rlk_av,limit=1] at @s run function rlk:view/spawn
tag @s remove rlk_body
# 아바타 클릭 실드: 없으면 만들고, 아바타 자리로 옮기고, 이번 틱에도 주인이 있다고 표시(표시가 없으면 combat/mshield_tick 이 지움)
execute unless entity @e[tag=rlk_avsh,limit=1] at @e[tag=rlk_av,limit=1] run summon minecraft:interaction ~ ~ ~ {Tags:["rlk_view","rlk_mshield","rlk_avsh"],width:1.3f,height:2.2f,response:false}
execute at @e[tag=rlk_av,limit=1] run tp @e[tag=rlk_avsh,limit=1] ~ ~-0.1 ~
tag @e[tag=rlk_avsh] add rlk_msync
# 지난 틱에 생긴 몹이 아바타를 노리게
execute as @e[tag=rlk_agq] run function rlk:view/mob_aggro
# 입력 → 아바타 이동 / 아바타가 맞았는지 / 조준점 / 카메라
function rlk:view/move
execute unless score #sprNow view = #spr view run function rlk:view/sprint_fov
execute as @e[tag=rlk_av,limit=1] run function rlk:view/av_tick
function rlk:view/aim
function rlk:view/ride_tick
# 2초마다: 투명 유지 · 손에 든 무기 맞춤 · 멈춰 선 몹의 어그로 다시 끌기 · 여분 아바타 정리
scoreboard players add #t view 1
execute if score #t view matches 40.. run function rlk:view/slow
