# 여분 아바타: 읽히지 않은 청크에 남았던 예전 아바타(view/spawn 의 kill 이 닿지 않음 — 먼 순간이동 뒤 새로 만들었을 때)가 다시 읽히면
# 상태(사망 연출 · 연출 카메라 잠금 · 개발자 모드)와 상관없이 그 틱에 지운다. 아바타는 하나뿐이어야 한다: @e[tag=rlk_av,limit=1] 을 쓰는
# 곳(피격 view/av_tick · av_hurt 등)이 옛것을 고르면 옛 마네킹의 깎인 바닐라 체력이 피해로 들어온다(예전에는 view/slow 가 2초마다, 평소 상태에서만)
execute as @e[tag=rlk_av] unless score @s avId = #avId view run function rlk:view/av_drop
# 서버 시작·/reload 뒤 첫 틱: 지난 접속에서 남은 아바타·받침을 정리하고 새로 만든다(개발자 모드를 켰다 끈 것과 같은 효과)
execute if score #vFresh view matches 1 run function rlk:view/fresh
# 시점 시스템 매 틱 (@s = 플레이어). player/tick 보다 먼저 실행된다
# 큰 제목(vBig = 제목 줄을 쓰는 남은 틱)은 모든 상태(F5 · 개발자 모드 · 사망)에서 틱마다 준다. 읽는 곳: F5 조준점
# (ride_tick: 이 줄 뒤에 읽음)
# 큰 제목이 끝나는 틱(1 → 0)에는 F5 조준점을 바로 다시 보내게 한다(ride_tick 의 10틱 셈 #xh view 를 9 로: 같은 틱의 뒤쪽에서
# 0 이 되어 view/xhair). 패링 · 닷지 덮개가 끝날 때마다 조준점이 최대 9틱 늦게 돌아오던 것을 없앤다(리뷰 A-09)
execute if score @s vBig matches 1 run scoreboard players set #xh view 9
execute if score @s vBig matches 1.. run scoreboard players remove @s vBig 1
# 아랫줄 글(홍련의 대사 · 안내)의 남은 틱 ttlT 도 여기서 틱마다 준다: 0 이 되는 틱에 ride_tick 이 아랫줄을 지운다. (팩을 나눌 때 이 셈이
# 레벨 업 레인과 함께 빠져, 12-22e 까지는 홍련의 대사가 사라지지 않았다.)
# 흐름 글은 flow/text_tick 이 자기 셈(#flTx fl)으로 다시 적는다
execute if score @s ttlT matches 1.. run scoreboard players remove @s ttlT 1
# 연출 카메라 잠금(FN-cam, mboss/cam/hold: 태그 rlk_mb_camh, 관전 모드로 카메라 거치대를 보는 중): 아바타 이동 · 조준 · 받침 다시 태우기를
# 쉰다(아바타는 그 자리에 남고, 풀릴 때 mboss/cam/release 가 플레이어를 아바타 자리로 돌려 다시 태움). 위의 두 줄이 아바타를 치웠거나 아바타가 없어졌으면
# 잠금을 풀지 않고 같은 틱에 mboss/cam/av 가 다시 만든다
execute if entity @s[tag=rlk_mb_camh] run return 0
# 시점은 F5 위쪽 시점 하나(1인칭 · 숄더뷰는 11-10 에 없앰). 개발자 모드만 아바타 없이 플레이어가 몸(view/fps_tick)
scoreboard players set #eff view 0
execute unless score @s devMode matches 1 run scoreboard players set #eff view 1
execute if score #eff view matches 0 run return run function rlk:view/fps_tick
# round D (레인 DS): 사망 연출 중(dthP 1~)의 시점은 player/death/view — 쓰러지는 동안은 받침에 그대로, 사망 공간에서는 할 일이 없다(붙들어 두는 받침은 player/death/seat)
execute if score @s dthP matches 1.. run return run function rlk:player/death/view
# 죽어 있는 동안은 쉰다(아바타는 그 자리에 남음)
execute if score @s dead matches 1 run return run function rlk:view/hold
execute unless entity @e[tag=rlk_av,limit=1] run function rlk:view/new
# 조준점 표식(rlk_aim)이 안 보이면(먼 순간이동 뒤 옛 자리의 청크가 내려감: 처음 접속 → 대기 칸, 클리어한 뒤의 다시 하기, /tp) 아바타 자리에 새로
execute unless entity @e[tag=rlk_aim,limit=1] at @e[tag=rlk_av,limit=1] if loaded ~ ~ ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_view","rlk_aim"]}
# 몸은 아바타다: 표식 rlk_body 가 빠져 있으면(사망 공간에서 시험 명령으로 옮겨 정리가 아바타를 못 본 때) 다시 붙인다
tag @e[tag=rlk_av] add rlk_body
tag @s remove rlk_body
# 아바타 클릭 실드: 없으면 만들고, 아바타 자리로 옮기고, 이번 틱에도 주인이 있다고 표시(표시가 없으면 combat/mshield_tick 이 지움). 표시는 옮긴 그 하나에만:
# 먼 이동 때 안 읽힌 청크에 남은 옛것은 그 청크가 다시 읽히는 틱에 지워진다
execute unless entity @e[tag=rlk_avsh,limit=1] at @e[tag=rlk_av,limit=1] run summon minecraft:interaction ~ ~ ~ {Tags:["rlk_view","rlk_mshield","rlk_avsh"],width:1.3f,height:2.2f,response:false}
execute at @e[tag=rlk_av,limit=1] run tp @e[tag=rlk_avsh,limit=1] ~ ~-0.1 ~
tag @e[tag=rlk_avsh,limit=1] add rlk_msync
# 지난 틱에 생긴 몹이 아바타를 노리게
execute as @e[tag=rlk_agq] run function rlk:view/mob_aggro
# 입력 → 아바타 이동 / 아바타가 맞았는지 / 조준점 / 카메라
function rlk:view/move
execute as @e[tag=rlk_av,limit=1] run function rlk:view/av_tick
function rlk:view/aim
function rlk:view/ride_tick
# 2초마다: 투명 유지 · 아바타의 팀
scoreboard players add #t view 1
execute if score #t view matches 40.. run function rlk:view/slow
