# 홍련 전투 팩(scarlet/) - 매 틱 실행
# 같은 효과음 겹침 방지 표시를 지움(build/psnd)
scoreboard players reset * snd
# uninstall 후에는 정지 (/reload 하면 다시 설치됨)
execute unless data storage rlk:config {installed:1b} run return 0
# ===== 'player' 태그 보유자만 시스템 적용. 2명 이상이면 전원 태그 제거 (인벤/아이템 저장소가 1인 기준) =====
execute store result score #pcount tmp if entity @a[tag=player]
# 태그를 잃으면 player/swing/tick 이 더 돌지 않으므로 휘두르기 잠금(1인칭 점프 수정자)을 먼저 푼다
execute if score #pcount tmp matches 2.. as @a[tag=player] run function rlk:player/swing/release
# 연출 카메라에 잡혀 있던 플레이어(mboss/cam/hold, 태그 rlk_mb_camh)도 이 길에서는 아래 줄이 돌지 않으므로 여기서 풀어 준다
execute if score #pcount tmp matches 2.. as @a[tag=rlk_mb_camh] run function rlk:mboss/cam/release
# 흰 방(settings/room/**)에 있던 플레이어도: 아래 줄들이 돌지 않으므로 여기서 돌려보낸다
execute if score #pcount tmp matches 2.. as @a[tag=player] if score @s dthP matches 5.. at @s run function rlk:settings/room/finish
# 그 밖에 화면과 몸에 걸려 있던 모든 것도(장면 · 검은 화면 · 사망 공간 · 시점)
execute if score #pcount tmp matches 2.. run function rlk:player/join/two
execute if score #pcount tmp matches 2.. run tag @a[tag=player] remove player
execute if score #pcount tmp matches 2.. run return 0
# 전투 개편 C: 입력 앞 단계. 이번 틱의 모든 피격(아바타의 바닐라 피격 · 보스)보다 먼저 패링 키 · 닷지 키와
# 우클릭(베타 스킬)을 받고, 이번 틱의 gametime(#now cb)과 퍼펙트 닷지 창(#dgOpen cb)을 정한다(player/def/input)
execute store result score #now cb run time query gametime
# round V (lane VP): 퍼펙트 패링 · 퍼펙트 닷지의 박자(player/def/beat/*). 박자가 도는 동안(#btK cb)만 그 시계가 이번 틱을 정한다: 세계를 멈춘
# 틱(#btHold cb 1)에는 아래의 적 쪽 줄들(몹의 타이머 · 근접 재판정: 각 줄의 `unless score #btHold cb
# matches 1`)과 중간보스(mboss/main 의 첫 줄이 되돌아감: 그 틱마다의 요청 #mbCam 도 지워지지 않아 연출 잠금이 이어진다),
# 닷지 재사용 대기가 돌지 않는다.
# #now cb = 전투 시계 = gametime − 지금까지 멈춘 틱(#btAdj cb): 창 · 잠금 · 재사용 대기는 멈추지 않은 세계의 틱 수로 센다
execute if score #btK cb matches 1.. run function rlk:player/def/beat/clock
scoreboard players operation #now cb -= #btAdj cb
# 베타 스킬의 이펙트: 나이와 그림 바꾸기(박자가 세계를 멈춘 틱에는 스스로 선다). 이 틱에 새로 생기는 이펙트보다 먼저
execute if entity @e[type=minecraft:text_display,tag=rlk_sk_fx,limit=1] run function rlk:player/sk/fx/tick
# 키의 층: F(패링 · 막기) · SPACE · 버스트 키가 눌려 있는지 · 이 틱에 새로 눌렸는지. 입력을 읽는 모든 줄보다 먼저
execute as @a[tag=player] at @s run function rlk:player/key/tick
execute as @a[tag=player] at @s run function rlk:player/def/input
execute store success score #dgOpen cb if score #now cb <= #dgEnd cb
# 창이 끝난 다음 틱에 시작 자리 상자를 지운다(그 틱을 놓쳤어도 지울 때까지: player/def/box_end)
execute if score #dgBox cb matches 1 if score #now cb >= #dgKill cb run function rlk:player/def/box_end

# 시점 시스템(숄더뷰): 몸(rlk_body) 정하기 · 아바타 이동 · 카메라. 플레이어가 없으면 아바타 정리
# 이전 틱 피격의 남은 넉백을 카메라 갱신 전에 적용
execute as @e[tag=rlk_plkb] run function rlk:player/knockback/tick
# 평타를 휘두르는 동안의 잠금(swHold): 이번 틱의 이동(view/move, 1인칭 점프 속성)보다 먼저 다시 구한다
execute as @a[tag=player] run function rlk:player/swing/tick
execute as @a[tag=player] run function rlk:view/tick
execute unless entity @a[tag=player,limit=1] if entity @e[tag=rlk_view,limit=1] run kill @e[tag=rlk_view]
execute as @a[tag=player] run function rlk:player/tick
# round D (레인 DS): 사망 연출(player/death/*) — 누군가 연출 중일 때만(#dthOn tmp 1~: player/death/start 가 켜고 cleanup 이 끈다)
execute if score #dthOn tmp matches 1.. as @a[tag=player] at @s run function rlk:player/death/tick
# 설정(rlk:settings): 채팅에서 누른 글 · 60초 뒤 명령의 답 되돌리기 · 흰 방
execute as @a[tag=player,scores={rlkSet=1..}] at @s run function rlk:settings/click
execute if score #setQ tmp matches 1.. run function rlk:settings/quiet
execute if score #wdOn tmp matches 1.. as @a[tag=player] at @s run function rlk:settings/room/tick

# 흐름(flow/tick): 맵 짓기 대기 · 처음 자리 · 공터(관문 · 자리 표시 몹 · 안내 글) · 길의 적의 타격 · 경기장 입구 · 홍련전 감시 · 클리어.
# 몹 처리보다 먼저: 이번 틱에 소환한 자리 표시 몹이 바로 아래 줄에서 팩의 몹이 된다(mob/setup)
function rlk:flow/tick

# 몹 처리 (넉백저항·경직·체력바·상태이상)
# 팩의 몹은 팩이 지은 공간 안의 생명체뿐이다 — 상자 x -192…1089, y 120…521, z -192…769: 야생 골짜기(맵 레인 field/**: x 821…1020,
# z -175…711, 바닥 y 201 · 언덕 ~238 · 나무 ≤ 249)와 경기장 hr_field(상자 x 832…928, z -40…56), 사망 공간
# (113…127 / 0…10, y 188…202). 흐름 레인이 z 를 193 → 769 로 넓혔다(공터 Z1 ~ Z4 의 자리 표시 몹). 그 밖의 생명체(월드의 동물 · 몬스터)는
# 체력바 · 클릭 실드 · 매 틱 처리를 받지 않는다. 예전 버전이 몹으로 만든 바깥 생명체는 0.5초마다 되돌린다(mob/outside).
execute as @e[x=-192,dx=1280,y=120,dy=400,z=-192,dz=960,type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:block_display,type=!minecraft:text_display,type=!minecraft:interaction,type=!minecraft:marker,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow,type=!minecraft:area_effect_cloud,type=!minecraft:item_frame,type=!minecraft:glow_item_frame,type=!minecraft:painting,tag=!rlk_mob,tag=!rlk_pet] at @s run function rlk:mob/setup
execute as @e[x=-192,dx=1280,y=120,dy=400,z=-192,dz=960,tag=rlk_mob,type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:block_display,type=!minecraft:text_display,type=!minecraft:interaction,type=!minecraft:marker,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow,type=!minecraft:area_effect_cloud,type=!minecraft:item_frame,type=!minecraft:glow_item_frame,type=!minecraft:painting] at @s run function rlk:mob/tick
# 어그로 유지: 0.5초마다 대상이 없는 몹을 다시 덤비게
scoreboard players add #aggT tmp 1
execute if score #aggT tmp matches 10.. run scoreboard players set #aggT tmp 0
execute if score #aggT tmp matches 0 as @e[tag=rlk_mob,tag=!rlk_pet] unless entity @s[x=-192,dx=1280,y=120,dy=400,z=-192,dz=960] run function rlk:mob/outside
execute if score #aggT tmp matches 0 as @e[tag=rlk_mob] run function rlk:mob/aggro_keep
# 12-24g 부터 대미지 숫자를 쓰지 않는다: 숫자가 떠 있을 때 저장된 예전 월드에 남은 것을 지운다
execute if score #aggT tmp matches 0 run kill @e[type=minecraft:text_display,tag=dmgText]
# 퍼펙트 패링의 멈춤(5틱) 중에 월드가 닫히면 세워 둔 몹이 NoAI 인 채로 저장된다: 다시 읽힌 뒤 0.5초 안에 푼다
execute if score #aggT tmp matches 0 unless score #btHeld cb matches 1 as @e[tag=rlk_bt_noai] run function rlk:player/def/beat/mob_free
# 체력바 정리: 몹 또는 체력바가 존재할 때만
execute if entity @e[tag=rlk_mob,limit=1] run function rlk:mob/hb_cleanup
execute unless entity @e[tag=rlk_mob,limit=1] if entity @e[tag=rlk_hb_bg,limit=1] run function rlk:mob/hb_cleanup
# 넘어진 채 쓰러진 작은 적의 앉은 자리
execute if entity @e[type=minecraft:block_display,tag=rlk_kd_seat,limit=1] run function rlk:mob/kd/orphan
# 몹 클릭 실드: 존재할 때만 (고아 정리 + 클릭/우클릭 폴링)
execute if entity @e[tag=rlk_mshield,limit=1] run function rlk:combat/mshield_tick

# 중간보스(tools/build_mboss_core.py): 전투가 시작된 뒤에만(#mbLive) 전투 · 공격 판정 · 보스바, 몸체가 없어지면 남은 보조 엔티티와 보스바 정리
execute if score #mbLive mb matches 1 run function rlk:mboss/main
# 전투가 없는데 홍련의 몸 · 장식이 남아 있으면 지운다(엔딩 중에 월드를 저장하고 나갔다가 다시 열면, 처치는 이미 인정됐고 몸은 몇 틱 뒤에
# 읽힌다). 0.5초마다. 장식(달무리)은 몸보다 늦게 읽히는 청크에 있어 따로 본다
execute unless score #mbLive mb matches 1 if score #aggT tmp matches 0 if entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:mboss/cleanup_aux
execute unless score #mbLive mb matches 1 if score #aggT tmp matches 0 if entity @e[type=minecraft:item_display,tag=rlk_hr_deco,limit=1] run function rlk:mboss/cleanup_aux
# 이야기의 장면(tools/build_story.py, rlk:story/**): 도는 동안만. 전투(mboss/main)보다 뒤, 카메라(cam/hold)보다 앞이라야 한다
execute if score #stOn st matches 1 run function rlk:story/tick
# 연출 카메라 잠금(FN-cam, tools/build_mboss_core.py mboss/cam/*): 보스 모듈이 이번 전투 틱에 요청했으면(#mbCam 1; mboss/main 이 틱마다 지우고
# 모듈의 틱이 다시 켬) 플레이어를 관전 모드로 카메라 거치대(#mbCamId 1 = rlk_mb_cam1, 2 = rlk_mb_cam2)에 붙여 두고(관전 중 Shift 는 관전을
# 풀므로 틱마다 다시 spectate), 요청이 멈추면(연출 끝 · 취소 · 멈춤 · 사망 · /reload · 정리) 잡혀 있던 플레이어(태그 rlk_mb_camh)를 바로 푼다:
# 관전 해제 · 게임 모드 복구 · 아바타 자리 · 보스 쪽 시선 · 받침 다시 탑승. 잡혀 있는 동안 view/tick 은 쉰다(그 파일의 한 줄)
execute if score #mbCam mb matches 1 as @a[tag=player,limit=1] run function rlk:mboss/cam/hold
execute unless score #mbCam mb matches 1 as @a[tag=rlk_mb_camh] run function rlk:mboss/cam/release
# 홍련의 대사(tools/build_dialogue.py): 떠 있는 동안만. 컷신이 이번 틱에 켜는 hudHold 와 카메라를 푸는 줄(액션바를 비움)보다 뒤에
execute if score #tkA sk matches 1 as @a[tag=player] at @s run function rlk:view/talk/tick
# 컷신의 건너뛰기 표시(tools/build_skip.py): 떠 있는 동안만. 장면이 이번 틱에 view/skip/tick 을 부르지 않았으면 흐려져 없어진다
execute if score #spS sk matches 1.. run function rlk:view/skip/watch
# 전투 개편 C: 퍼펙트 닷지 창 동안 보스의 위험 지대를 닷지를 시작한 자리에서 한 번 더 판정(mboss/near_all; 몸이 이미 빠져나간 퍼펙트 닷지)
execute if score #dgOpen cb matches 1 if score #mbLive mb matches 1 unless score #mbPause mb matches 1 unless score #btHold cb matches 1 run function rlk:mboss/near_all
execute if score #mbBar mb matches 1 unless score #mbLive mb matches 1 run function rlk:mboss/bars_hide
# 전투 개편 C: 패링 · 닷지 · 경고 섬광 효과의 나이(player/def/fx/world)
execute if entity @e[tag=rlk_cb_fx,limit=1] run function rlk:player/def/fx/world
# round V: 박자가 도는 동안의 뒤쪽 일(느린 화면의 디스플레이 보간 늘이기; player/def/beat/post)
execute if score #btK cb matches 1.. run function rlk:player/def/beat/post

# 버려진 UI 아이템 제거: 바닥에 아이템 엔티티가 하나라도 있을 때만
execute if entity @e[type=minecraft:item,limit=1] run function rlk:cleanup_grounditems

# 눈앞 atkBlock/atkStrike 인터랙션 유지 + 좌클릭 폴링(공격). 우클릭(베타 스킬)은 맨 앞의 player/def/input 이 받는다
execute as @a[tag=player] run function rlk:combat/atkblock_manage
# 닷지 방향용 이전 위치 저장(다음 틱 델타)
# round Z (레인 ZE): 몸(마네킹 아바타 또는 플레이어)의 NBT 전체를 두 번 읽던 것을, 몸의 자리에 잠깐 세운 표식의 Pos 한 번으로(player/dash_prev)
execute if entity @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] summon minecraft:marker run function rlk:player/dash_prev
# 접속 처리(예전 로비의 접속 줄): 처음 접속 · 다시 접속 · 'player' 태그 받기 → 흐름 훅 flow/on_join
function rlk:player/join/tick
