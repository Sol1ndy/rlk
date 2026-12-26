# 맵을 처음부터 (사용: /function rlk:reset). 언제 불러도 된다: 공터 싸움 · 홍련전 · 컷신 · 사망 공간 · 클리어한 뒤 · 맵을 짓는 중.
# 진행 · 공터 · 관문 · 플레이어를 처음 상태로 하고 스폰 공터에 세운다(flow/intro: 맵에 처음 섰을 때와 같은 함수). /trigger flRetry set 2 도 이것이다(flow/retry).
# 블록은 다시 짓지 않는다(부순 블록까지 되돌리려면 flow/test/rebuild). 앞의 판이 지은 골짜기(도장 rlk:field built 가 다르다)면 새로 짓고, 다 지어지면 저절로 처음부터 시작한다
# 팩이 꺼져 있으면(rlk:uninstall 뒤) 아무것도 하지 않는다: /reload 로 켠 뒤에
execute unless data storage rlk:config {installed:1b} run return 0
# 맵이 아직 없으면(짓는 중 · 짓기 실패): 대기 칸에서 기다린다. 다 지어지면 저절로 처음부터 시작한다(flow/hold/end → flow/intro)
execute unless score #fieldBuilt field matches 1 as @a[tag=player,limit=1] at @s run function rlk:flow/hold/start
execute unless score #fieldBuilt field matches 1 run return 0
# 흰 방(설정)에 있으면 먼저 돌아온다
execute as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
# 하던 것을 접는다: 홍련전(보상 · 훅 없음; 연출 카메라도 풀린다), 퍼펙트 패링 · 닷지의 박자, 밀려나던 몸
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
execute if score #btK cb matches 1.. run function rlk:player/def/beat/end
kill @e[tag=rlk_plkb]
execute as @a[tag=player] run function rlk:view/post/clear
execute as @a[tag=player] run function rlk:view/post/grade_off
# 세워 둔 라이덴의 모델
function rlk:raiden/hide
# 경기장이 2페이즈의 진홍 · 검정이면 달밤으로
function rlk:flow/arena/look_home
# 아직 자리에 서지 않은 것으로 한다: 플레이어가 없거나 쓰러져 있어도 들어올 때 · 되살아날 때 flow/intro 가 돈다(flow/on_join · flow/on_death)
scoreboard players set #flPl fl 0
execute unless data storage rlk:field {built:"field@2"} run function rlk:flow/rebuild
# 사망 연출 중: 「돌아가기」를 누른 것과 같다. 검은 화면 아래에서 flow/on_death 가 flow/intro 를 부른다. 스폰의 청크는 지금부터 고정해 둔다.
# 이미 돌아가는 중(3단계)이면 위의 #flPl 0 만으로 충분하다. 또 누르게 하면 화면이 다시 검어진다
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run function rlk:flow/fc_set with storage rlk:field map.spawn
execute as @a[tag=player,scores={dthP=1..2},limit=1] run return run function rlk:player/death/back
execute if score #fieldBuilt field matches 1 as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/intro
