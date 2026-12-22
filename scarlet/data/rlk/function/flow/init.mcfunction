# 흐름(flow/**) 초기화: rlk:load 가 flow/on_join 줄 바로 앞에서 부른다(멱등). 점수 · 글 표 · 이야기 맵의 세계 규칙 · 맵(처음 한 번 짓기).
# 진행 점수(목표 fl): #flSt 단계(0 자리에 서기 전, 1 ~ 4 다음 공터, 5 경기장 입구 열림, 6 홍련전, 7 격파) · #flZs 지금 공터(0 기다림, 1 싸움)
# · #flPl 처음 자리에 섬 · #flHold 맵 짓기 대기 · #flG<n> 관문 n 을 닫아 둠(5 = 경기장 틈) · #flGen 자리 표시 몹 세대.
# 엔티티 점수: flTk 수련 검객의 타격 시계 · flGn 그 몹의 세대 · flSd 추격 허스크의 번호(겹쳤을 때 비켜 서는 쪽) · flCt 벤 횟수(차례). 트리거 flRetry(클리어 화면의 버튼).
scoreboard objectives add fl dummy
scoreboard objectives add flTk dummy
scoreboard objectives add flGn dummy
scoreboard objectives add flRetry trigger
scoreboard objectives modify flRetry displayname {text:"다시 하기",font:"minecraft:default"}
scoreboard objectives add flSd dummy
scoreboard objectives add flCt dummy
function rlk:flow/text
# 맵(맵 레인 tools/build_field.py): 목표 field · 자연 스폰 · 시간 · 날씨 끄기 · 자리에 따른 하늘 고리(그믐 · 멈춘 시계) · 맵 지점(rlk:field map)
function rlk:field/init
# 이야기 맵의 세계 규칙(26.3 이름, 서버에서 확인): 불이 번지지 않음(플레이어 둘레 0칸), 몹이 블록을 건드리지 않음, 몹이 아무것도 떨구지 않음,
# 바로 부활(이 팩의 사망 연출은 플레이어를 죽이지 않는다: 바닐라 사망은 /kill · 공허뿐), 부활 자리 그대로, 인벤토리 유지
gamerule fire_spread_radius_around_player 0
gamerule mob_griefing false
gamerule mob_drops false
gamerule immediate_respawn true
gamerule respawn_radius 0
gamerule keep_inventory true
# 평화로움이면 자리 표시 몹(허스크)이 바로 사라진다: 보통으로
execute store result score #flDf fl run difficulty
execute if score #flDf fl matches 0 run difficulty normal
# 진행 점수의 기본값(처음 로드)
execute unless score #flSt fl matches 0.. run scoreboard players set #flSt fl 0
execute unless score #flZs fl matches 0.. run scoreboard players set #flZs fl 0
execute unless score #flPl fl matches 0.. run scoreboard players set #flPl fl 0
execute unless score #flHold fl matches 0.. run scoreboard players set #flHold fl 0
execute unless score #flGen fl matches 0.. run scoreboard players set #flGen fl 0
scoreboard players set #flChT fl 0
execute unless score #flDg fl matches 0.. run scoreboard players set #flDg fl 0
execute unless score #flTry fl matches 0.. run scoreboard players set #flTry fl 0
execute unless score #flG1 fl matches 0.. run scoreboard players set #flG1 fl 0
execute unless score #flG2 fl matches 0.. run scoreboard players set #flG2 fl 0
execute unless score #flG3 fl matches 0.. run scoreboard players set #flG3 fl 0
execute unless score #flG4 fl matches 0.. run scoreboard players set #flG4 fl 0
execute unless score #flG5 fl matches 0.. run scoreboard players set #flG5 fl 1
execute unless score #flT0 fl matches -2147483648.. run scoreboard players set #flT0 fl 0
execute unless score #flJ0 fl matches -2147483648.. run scoreboard players set #flJ0 fl 0
execute unless score #flTx fl matches 0.. run scoreboard players set #flTx fl 0
execute unless score #flCl fl matches 0.. run scoreboard players set #flCl fl 0
execute unless score #flLk fl matches 0.. run scoreboard players set #flLk fl 0
execute unless score #flGo fl matches 0.. run scoreboard players set #flGo fl 0
execute unless score #flFc fl matches 0.. run scoreboard players set #flFc fl 0
execute unless data storage rlk:flow cp run data modify storage rlk:flow cp set from storage rlk:field map.spawn
# 처음 로드(또는 실패한 짓기): 맵을 짓는다(약 900틱). 그동안 플레이어는 스폰 위 대기 칸에서 기다린다(flow/hold/*)
execute unless score #fieldBuilt field matches 1 unless score #fieldPhase field matches 1..3 run function rlk:field/build/start
# 지금 공터의 지점(맵 자료가 바뀌었을 수 있으니 다시 읽음) · 관문은 모두 다시 맞춤
execute if score #flSt fl matches 1..4 run function rlk:flow/zone/load_cur
function rlk:flow/gate/dirty_all
# 이 로드에서 부르는 flow/on_join 은 리로드(플레이어를 옮기지 않음). 다음 flow/tick 이 0 으로
scoreboard players set #flRl fl 1
