# 다시 접속 (@s = 플레이어). 시점 엔티티를 새로 (view/fresh)
scoreboard players set @s rlkLeave 0
scoreboard players set #vFresh view 1
# 고정 스탯을 다시 받는다: 월드를 다시 열 때의 load 는 플레이어가 들어오기 전에 돌아서, 새 데이터팩의 값(공격력 등)이 옛 월드의 플레이어에게
# 가지 않았다(12-23d 에서 찾음)
execute if entity @s[tag=player] run function rlk:player/stats
# 닷지 · 평타 · 박자(퍼펙트 패링 · 닷지) 중에 나갔어도 남은 것이 이어지지 않게: 이동과 선입력, 박자의 시야 수정자와 몸의 빛 표시(박자의 끝은
# 접속해 있는 플레이어만 치운다: player/def/beat/end)
function rlk:player/dodge/cut
attribute @s minecraft:movement_speed modifier remove rlk:beat_fov
scoreboard players set @s pbTint 0
scoreboard players set @s pbGlow 0
# 연출 카메라에 잡힌 채로 나갔으면 한 번 푼다. 장면이 아직 돌고 있으면(서버에서 엔딩 중에 끊겼을 때) 다음 틱에 다시 잡으면서 화면 효과 · 달 · 배우까지
# 되돌린다(boss/scarlet/seq/*/lock · again)
function rlk:mboss/cam/release
# 나갈 때 걸려 있던 화면 효과는 플레이어 데이터에 남아 다시 걸린 채로 들어온다
function rlk:view/post/clear
scoreboard players set #warm sk 0
# 흐름 훅 on_join 은 홍련 전투 밖에서만 (#spOn / #mbLive 가 1 이면 안 부른다: 전투 중 재접속은 보스 쪽 pause / resume 이 맡는다)
execute unless score #mbLive mb matches 1 unless score #spOn mb matches 1 if entity @s[tag=player] at @s run function rlk:flow/on_join
# 홍련전 · 공터 싸움 중에 다시 들어오면(월드를 저장하고 나갔다가 다시 엶): 클라이언트가 아직 읽는 중이고 1인칭으로 시작하므로 3초 쉬게 하고
# (홍련전 = 보스 쪽 멈춤 #mbRj mb, mboss/world / 공터의 몹 = 타격 시계의 쉼), F5 안내(flow/text 에 있으면)를 띄운다
execute if score #mbLive mb matches 1 if entity @s[tag=player] run scoreboard players set #mbRj mb 60
execute if score #mbLive mb matches 1 if entity @s[tag=player] if data storage rlk:flow txt.f5 run tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
execute if score #flZs fl matches 1 as @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm] run scoreboard players set @s flTk -60
