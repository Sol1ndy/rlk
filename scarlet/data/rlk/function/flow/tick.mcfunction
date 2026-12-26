# 흐름 매 틱(rlk:tick 이 몹 처리 앞에서 부른다; 실행자 없음). 맵 짓기 대기 → 처음 자리 → 이야기(#flSy fl: 오프닝 · 문 앞 · 함께 걷는 홍련) → 공터 · 관문 · 경기장 입구 · 전투 감시 · 클리어.
execute if score #flRl fl matches 1 run scoreboard players set #flRl fl 0
# 노는 중에 난이도를 평화로움으로 바꾸면 자리 표시 몹(좀비)과 홍련의 몸(허스크)이 그 틱에 사라진다: 엔티티가 움직이기 전에 보통으로 되돌린다(매 틱)
execute store result score #flDf fl run difficulty
execute if score #flDf fl matches 0 run difficulty normal
scoreboard players add #flTk fl 1
execute if score #flTk fl matches 20.. run scoreboard players set #flTk fl 0
# 다른 세대의 자리 표시 몹(사망 · 다시 시작 · 다시 짓기 때 읽히지 않은 청크에 남았던 것): 다시 읽히면 지운다(맵을 짓는 동안에도)
execute as @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm] unless score @s flGn = #flGen fl run function rlk:flow/zone/stale
execute as @e[tag=rlk_fl_dm] unless score @s flGn = #flDg fl run function rlk:flow/zone/stale
execute as @e[type=minecraft:marker,tag=rlk_cp] unless score @s flGn = #cpG fl at @s run function rlk:flow/cp/stale
execute if score #flTk fl matches 7 if entity @e[type=minecraft:husk,tag=rlk_fl_placeholder,limit=1] run function rlk:flow/zone/old_mob
# 맵을 짓는 동안: 대기 칸(flow/hold/tick)만
execute if score #flHold fl matches 1 as @a[tag=player,limit=1] at @s run return run function rlk:flow/hold/tick
# 지은 맵을 다시 짓기 시작함(누가 rlk:field/build/start 를 바로 부름; 시험 flow/test/rebuild 는 이 정리를 먼저 한다): 홍련전 · 공터를 접고 대기 칸으로
execute unless score #fieldBuilt field matches 1 if score #flPl fl matches 1 run function rlk:flow/rebuild_seen
execute unless score #fieldBuilt field matches 1 run return 0
# 지어진 뒤 아직 자리에 서지 않았으면(아무도 없을 때 다 지어짐) 지금 스폰으로
execute unless score #flPl fl matches 1 as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/intro
execute unless score #flPl fl matches 1 run return 0
# 사망 연출 중: 돌아갈 자리(체크포인트 rlk:flow cp)의 청크를 미리 고정한다(flow/on_death 의 이동이 읽힌 청크에 닿게). 고정 풀기 시계
execute unless score #flFc fl matches 1 if entity @a[tag=player,scores={dthP=1..},limit=1] run function rlk:flow/fc_set with storage rlk:flow cp
execute if score #flFc fl matches 1 run function rlk:flow/fc_tick
# 흐름 글의 남은 틱(ttlT) · 기다리는 글(다른 큰 제목이 끝나면)
execute if score #flTx fl matches 1.. run function rlk:flow/text_tick
execute if data storage rlk:flow pk.k as @a[tag=player,scores={dead=0},limit=1] unless score @s vBig matches 1.. at @s run function rlk:flow/say_now with storage rlk:flow pk
# 관문
function rlk:flow/gate/tick
# Z0 허수아비: 없으면(그 청크가 읽혀 있을 때) 하나 세우고, 1초마다 체력을 채운다(쓰러지지 않는 연습 상대)
execute if score #flTk fl matches 3 if score #flSy fl matches 4.. unless entity @e[tag=rlk_fl_dm,limit=1] run function rlk:flow/zone/dm with storage rlk:field map.spawn
execute if score #flTk fl matches 3 as @e[tag=rlk_fl_dm] run scoreboard players operation @s mhpC = @s mhpM
# 다시 하기 트리거 flRetry(1 다시 도전 · 2 처음부터)
execute as @a[tag=player,scores={flRetry=1..}] at @s run function rlk:flow/retry
# 전투 감시 · 클리어 · 경기장 겉모습 되돌리기가 끝났는지
execute if score #flSt fl matches 6 run function rlk:flow/arena/watch
execute if score #flCl fl matches 1.. run function rlk:flow/clear/tick
execute if score #flLk fl matches 1 run function rlk:flow/arena/look_done
# 옛 판의 경기장을 새 판으로 다시 짓는 일이 끝나지 않았으면(청크를 기다리다 그만둔 때) 1초마다 다시
execute if score #flRn fl matches 1 if score #flTk fl matches 13 run function rlk:flow/arena/renew
# 길에서 홍련이 한 말(flow/ls)의 「[ 여기 ]」 는 채팅에 남아 언제든 눌린다: 말한 뒤로 싸움(단계 6) 밖에서는 누를 때 뜨는 바닐라의 답을 꺼 둔다. 끄는 것은 60초씩이므로(settings/quiet) 30초마다 다시
execute if score #lsD fl matches 9 if score #flSt fl matches 4..5 unless score #setQ tmp matches 600.. run function rlk:settings/hush
# 이야기: 검은 화면 아래에서 먼 자리로 옮기는 동안(먼 이동도 그 안에서 기다린다)
execute if score #opP fl matches 1.. run return run function rlk:flow/op/black/tick
# 먼 이동(flow/go)을 기다리는 동안은 공터 · 입구 · 길의 적이 쉰다(플레이어가 아직 옛 자리에 있음)
execute if score #flGo fl matches 1 run return run function rlk:flow/go_tick
# 이야기: 오프닝(설정 · 장면 a · b). 장면이 도는 동안(rlk:story/**)은 공터 · 입구 · 동행이 쉰다
execute if score #flSy fl matches 1..3 run return run function rlk:flow/op/tick
execute if score #stOn st matches 1 run return 0
# 앞의 판에서 지은 세계: 일심정토를 뒤에서 한 번 짓는다
execute if score #flRp fl matches 1 if score #flTk fl matches 17 unless score #flRn fl matches 1 unless score #spOn mb matches 1 unless score #mbLive mb matches 1 run function rlk:flow/arena/plane
# 함께 걷는 홍련(플레이어가 쓰러지는 동안에도 서 있다. 사망 공간 · 흰 방에 가 있는 동안은 쉰다: 그녀는 있던 데 있다)
execute if score #flSy fl matches 4..6 unless score #flSt fl matches 6.. if entity @a[tag=player,limit=1] unless entity @a[tag=player,scores={dthP=2..},limit=1] run function rlk:flow/cp/tick
# 여기부터 살아 있는 플레이어가 있을 때만(사망 연출 중이면 공터 · 입구 · 길의 적이 쉰다)
execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0
# 길에서 홍련이 채팅으로 하는 조작법의 말. 공터보다 먼저다: 그 공터의 줄이 남은 동안 적이 기다린다(#lsH). 흰 방에 가 있는 동안은 쉰다
execute if score #flSy fl matches 4 if score #flSt fl matches 1..4 as @a[tag=player,scores={dead=0},limit=1] unless score @s dthP matches 1.. at @s run function rlk:flow/ls/tick
execute if score #flSt fl matches 1..4 as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/zone/tick
# 단계 5: 일심정토로 통하는 문이 서 있는 동안은 그 문 앞, 걷힌 뒤(이야기 9)는 홍련의 경기장 입구
execute if score #flSt fl matches 5 if score #flSy fl matches 4..6 as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/door/tick
execute if score #flSt fl matches 5 if score #flSy fl matches 8 run function rlk:flow/door/after
execute if score #flSt fl matches 5 if score #flSy fl matches 9 as @a[tag=player,scores={dead=0},limit=1] at @s run function rlk:flow/arena/tick
execute if score #flSt fl matches 7 if score #flCl fl matches 0 run function rlk:flow/arena/after with storage rlk:field map.arena.respawn
# 길의 적: 쫓아와 앞에 서고(flow/tr/ch), 차례가 온 하나가 정해진 박자로 벤다(flow/tr/turn). 박자(퍼펙트 패링 · 닷지)가 세계를 멈춘 틱에는 쉰다(README 8절)
execute unless score #btHold cb matches 1 as @e[tag=rlk_fl_ch] at @s run function rlk:flow/tr/ch
execute if score #flZs fl matches 1 unless score #btHold cb matches 1 run function rlk:flow/tr/turn
