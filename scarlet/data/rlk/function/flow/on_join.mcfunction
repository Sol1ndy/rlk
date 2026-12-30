# 흐름 훅: 플레이어가 들어옴 (@s = 'player' 태그의 플레이어, at @s). 부르는 곳(모두 홍련전 밖에서만):
#   player/join/first · player/join/rejoin · player/join/claim(player/reset_one 뒤) · rlk:load(리로드; flow/init 이 #flRl fl 1)
# 맵이 아직 없으면 스폰 위 대기 칸에서 기다리게 하고(flow/hold/*), 처음이면 스폰 공터에 세운다(flow/intro). 그 밖에는 자리를 옮기지 않는다.
# 채팅에 남은 홍련의 「[ 여기 ]」(flow/ls/table)는 언제나 눌린다: 누른 뒤에는 settings/click 이 다시 연다
scoreboard players enable @s rlkSet
# 키 설정 안내(flow/text 에 있으면): 첫 공터를 깰 때까지 들어올 때마다(맵을 짓는 동안 바꿀 수 있게 맨 먼저. 채팅은 10초쯤 뒤 흐려지고, 나갔다 오면 없어진다)
# 예전 판으로 만들어 더 나아간 월드에서는 한 번(#flKey)
execute unless score #flRl fl matches 1 unless score #flSt fl matches 2.. run function rlk:flow/keys
execute unless score #flRl fl matches 1 unless score #flKey fl matches 1 run function rlk:flow/keys
execute unless score #fieldBuilt field matches 1 run return run function rlk:flow/hold/start
execute if score #flHold fl matches 1 run return run function rlk:flow/hold/tick
execute unless score #flPl fl matches 1 run return run function rlk:flow/intro
# 이야기의 검은 화면 아래에 있었다: 그 일을 처음부터 다시(리로드도)
execute if score #opP fl matches 1.. run return run function rlk:flow/op/black/again
# 리로드: 아무것도 하지 않는다(장면은 엔진이 스스로 처음부터 다시 돌린다)
execute if score #flRl fl matches 1 run return 0
# 다시 접속: 클라이언트는 1인칭으로 시작하므로 F5 안내를 다시(flow/text 에 있으면)
execute if data storage rlk:flow txt.f5 run tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
# 장면 중에 나갔다(또는 둘째 플레이어로 끊겼다): 그 장면을 처음부터. 소용돌이로 걸어 들어가던 중(장면 g)이면 문 앞에서 다시
execute if score #flSy fl matches 2..3 run return run function rlk:flow/op/resume
execute if score #flSy fl matches 5 run return run function rlk:flow/op/resume
execute if score #flSy fl matches 8 run return run function rlk:flow/op/resume
execute if score #stOn st matches 1 run return run function rlk:flow/door/back
# 클리어한 월드를 다시 열었으면: 클리어 글의 채팅 줄을 다시(예전 채팅은 사라졌다), 다시 하기 트리거(flow/retry)도 연다. 아직이면(#flCl) 곧 나온다
execute if score #flSt fl matches 7 unless score #flCl fl matches 1.. if data storage rlk:flow txt.clear.c run tellraw @s {nbt:"txt.clear.c",storage:"rlk:flow",interpret:true}
execute if score #flSt fl matches 7 run scoreboard players enable @s flRetry
