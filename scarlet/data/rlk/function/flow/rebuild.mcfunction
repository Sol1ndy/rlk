# 골짜기를 새로 짓는다 (실행자 없음; rlk:reset 이 앞의 판에서 지은 세계에서 · 시험 flow/test/rebuild): 하던 것을 접고 자리 표시 몹을 모두 지운다. 플레이어는 대기 칸에서 기다리고(쓰러져 있으면
# 돌아온 뒤에: flow/on_death), 다 지어지면 처음처럼 스폰 공터에 선다(flow/hold/end → flow/intro)
function rlk:flow/test/pre
scoreboard players add #flDg fl 1
kill @e[tag=rlk_fl_placeholder]
scoreboard players set #flPl fl 0
function rlk:field/build/start
execute as @a[tag=player,scores={dead=0},limit=1] run function rlk:flow/hold/start
