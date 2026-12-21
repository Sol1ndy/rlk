# 다시 접속 (@s = 플레이어). 시점 엔티티를 새로 (view/fresh)
scoreboard players set @s rlkLeave 0
scoreboard players set #vFresh view 1
# 흐름 훅 on_join 은 홍련 전투 밖에서만 (#spOn / #mbLive 가 1 이면 안 부른다: 전투 중 재접속은 보스 쪽 pause / resume 이 맡는다)
execute unless score #mbLive mb matches 1 unless score #spOn mb matches 1 if entity @s[tag=player] at @s run function rlk:flow/on_join
