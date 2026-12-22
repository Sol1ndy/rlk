# 지은 맵을 다시 짓기 시작함 (실행자 없음; flow/tick: #fieldBuilt field 가 1 이 아닌데 플레이어는 자리에 서 있음 — 누가 rlk:field/build/start 를
# 바로 불렀다. 시험 flow/test/rebuild 는 먼저 같은 정리를 하고 부르므로 여기로 오지 않는다). 짓는 동안 흐름은 쉬므로(flow/tick) 그 전에:
# 홍련전 · 공터를 접고(flow/test/pre: 보상 · 훅 없음), 허수아비까지 자리 표시 몹을 모두 지우고(세대 #flGen · #flDg 를 올림: 읽히지 않은
# 청크의 것은 다시 읽히는 틱에 flow/tick 이 지운다), 플레이어는 대기 칸으로(flow/hold/start). 다 지어지면 처음처럼 스폰 공터
# (flow/hold/end → flow/intro: 진행도 처음부터). 플레이어가 없으면 자리에 서기 전으로만(다음 접속이 대기 칸)
function rlk:flow/test/pre
scoreboard players add #flDg fl 1
scoreboard players set #flPl fl 0
execute as @a[tag=player,limit=1] run function rlk:flow/hold/start
