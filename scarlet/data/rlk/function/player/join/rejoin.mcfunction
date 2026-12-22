# 다시 접속 (@s = 플레이어). 시점 엔티티를 새로 (view/fresh)
scoreboard players set @s rlkLeave 0
scoreboard players set #vFresh view 1
# 흐름 훅 on_join 은 홍련 전투 밖에서만 (#spOn / #mbLive 가 1 이면 안 부른다: 전투 중 재접속은 보스 쪽 pause / resume 이 맡는다)
execute unless score #mbLive mb matches 1 unless score #spOn mb matches 1 if entity @s[tag=player] at @s run function rlk:flow/on_join
# 홍련전 · 공터 싸움 중에 다시 들어오면(월드를 저장하고 나갔다가 다시 엶): 클라이언트가 아직 읽는 중이고 1인칭으로 시작하므로 3초 쉬게 하고
# (홍련전 = 보스 쪽 멈춤 #mbRj mb, mboss/world / 공터의 몹 = 타격 시계의 쉼), F5 안내를 띄운다
execute if score #mbLive mb matches 1 if entity @s[tag=player] run scoreboard players set #mbRj mb 60
execute if score #mbLive mb matches 1 if entity @s[tag=player] run tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
execute if score #flZs fl matches 1 as @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm] run scoreboard players set @s flTk -60
