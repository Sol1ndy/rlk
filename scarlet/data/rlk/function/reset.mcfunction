# 맵을 처음부터 (사용: /function rlk:reset). 언제 불러도 된다: 공터 싸움 · 홍련전 · 컷신 · 사망 공간 · 클리어 화면 · 맵을 짓는 중.
# 진행 · 공터 · 관문 · 플레이어를 처음 상태로 하고 스폰 공터에 세운다(flow/intro: 맵에 처음 섰을 때와 같은 함수). 클리어 화면의 [처음부터]도 이것이다.
# 블록은 다시 짓지 않는다(부순 블록까지 되돌리려면 flow/test/rebuild)
execute unless data storage rlk:config {installed:1b} run return run tellraw @a [{text:"[리셋] ",color:"red",bold:true},{text:"팩이 꺼져 있습니다. /reload 로 켠 뒤에 쓰세요.",color:"gray",bold:false}]
# 맵이 아직 없으면(짓는 중 · 짓기 실패): 대기 칸에서 기다린다. 다 지어지면 저절로 처음부터 시작한다(flow/hold/end → flow/intro)
execute unless score #fieldBuilt field matches 1 as @a[tag=player,limit=1] at @s run function rlk:flow/hold/start
execute unless score #fieldBuilt field matches 1 run return run tellraw @a [{text:"[리셋] ",color:"red",bold:true},{text:"맵을 짓는 중입니다. 다 지어지면 처음부터 시작합니다.",color:"gray",bold:false}]
# 하던 것을 접는다: 홍련전(보상 · 훅 없음; 연출 카메라도 풀린다), 퍼펙트 패링 · 닷지의 박자, 밀려나던 몸
execute if score #spOn mb matches 1 run function rlk:mboss/cleanup
execute if score #mbLive mb matches 1 run function rlk:mboss/cleanup
execute if score #btK cb matches 1.. run function rlk:player/def/beat/end
kill @e[tag=rlk_plkb]
# 경기장이 2페이즈의 진홍 · 검정이면 달밤으로
function rlk:flow/arena/look_home
# 아직 자리에 서지 않은 것으로 한다: 플레이어가 없거나 쓰러져 있어도 들어올 때 · 되살아날 때 flow/intro 가 돈다(flow/on_join · flow/on_death)
scoreboard players set #flPl fl 0
tellraw @a [{text:"[리셋] ",color:"red",bold:true},{text:"처음부터 다시 시작합니다.",color:"gray",bold:false}]
# 사망 연출 중: 「돌아가기」를 누른 것과 같다. 검은 화면 아래에서 flow/on_death 가 flow/intro 를 부른다. 스폰의 청크는 지금부터 고정해 둔다.
# 이미 돌아가는 중(3단계)이면 위의 #flPl 0 만으로 충분하다. 또 누르게 하면 화면이 다시 검어진다
execute if entity @a[tag=player,scores={dthP=1..},limit=1] run function rlk:flow/fc_set with storage rlk:field map.spawn
execute as @a[tag=player,scores={dthP=1..2},limit=1] run return run function rlk:player/death/back
execute as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/intro
