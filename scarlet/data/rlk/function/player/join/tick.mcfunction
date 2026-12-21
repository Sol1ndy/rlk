# 접속 처리 (rlk:tick 의 맨 끝; 예전 lobby/tick 의 접속 줄). 로비는 없다: 로비가 플레이어를 받던 세 자리가 흐름 훅 flow/on_join 을 부른다
execute as @a[tag=!rlk_seen] run function rlk:player/join/first
execute as @a[scores={rlkLeave=1..}] run function rlk:player/join/rejoin
execute store result score #on tmp if entity @a
execute unless entity @a[tag=player] if score #on tmp matches 1 as @a[limit=1] run function rlk:player/join/claim
