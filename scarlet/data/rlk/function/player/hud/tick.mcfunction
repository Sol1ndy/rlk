# 플레이어 HUD (@s = 플레이어, 매 틱; 사용자 12-23): 왼쪽 아래 BU(버스트 에너지) · BE(베타 에너지) · HP, 오른쪽 아래 스킬 네 개. 액션바 한 줄로 그리고,
#   화면 구석으로 가는 것은 리소스팩의 core/text 셰이더다(tools/build_player_hud.py). 바닐라 HUD 는 리소스팩에서 투명하다.
#   한 줄 = 저장소 rlk:hud v. v.extra 의 번호: 0 바탕 · 1 오른쪽 바탕 · 2 글자 · 3 bu 빈칸 · 4 bu · 5 be 빈칸 · 6 be · 7 hp 빈칸 · 8 잃은 체력 · 9 hp · 10 반짝임 ·
#   11 원판 · 12 테 · 13~16 스킬 1~4 · 17 발동 섬광 · 18 누른 숫자 · 19 유예 고리 · 20 숫자 받침 · 21 소모량 · 22 숫자와, 가운데에 함께 누르는 것(베타 = 마우스 오른쪽 버튼, 버스트 = 왼쪽 Alt) ·
#   23~25 오버 드라이브의 남은 시간(BU 위의 붉은 줄: 바탕 실선 · 붉은 날 · 흰 끝)
#   바뀐 부분만 다시 쓰고(#h… sk = 마지막에 그린 값), 바뀐 틱과 10틱마다 보낸다(액션바는 60틱 뒤에 흐려진다)
# 다른 액션바 안내(건너뛰기 등)가 떠 있는 동안(hudHold)은 덮어쓰지 않음
execute if score @s hudHold matches 1.. run scoreboard players set #hT sk 10
execute if score @s hudHold matches 1.. run return run scoreboard players remove @s hudHold 1
# 사망 공간(player/death/*)에서는 없음
execute if score @s dthP matches 2.. run return run scoreboard players set #hT sk 10
scoreboard players set #hS sk 0

# HP: 네모 120개(40줄 × 3). #n = 올림(현재 체력 × 120 / 최대 체력)
scoreboard players operation #n sk = @s curHealth
scoreboard players operation #n sk *= #120 sk
scoreboard players operation #n sk += @s maxHealth
scoreboard players remove #n sk 1
scoreboard players operation #n sk /= @s maxHealth
execute if score #n sk matches ..-1 run scoreboard players set #n sk 0
execute if score #n sk matches 121.. run scoreboard players set #n sk 120
# 잃은 체력(#tr, 네모 수): 맞은 뒤 12틱 동안 붉게 남아 있다가 틱마다 3개씩 줄어든다
execute unless score #tr sk matches 0.. run scoreboard players operation #tr sk = #n sk
execute if score #tr sk < #n sk run scoreboard players operation #tr sk = #n sk
execute if score #hHp sk matches 0.. if score #n sk < #hHp sk run scoreboard players set #trT sk 12
execute if score #trT sk matches 1.. run scoreboard players remove #trT sk 1
execute unless score #trT sk matches 1.. if score #tr sk > #n sk run scoreboard players remove #tr sk 3
execute if score #tr sk < #n sk run scoreboard players operation #tr sk = #n sk
execute unless score #n sk = #hHp sk run function rlk:player/hud/hp
execute unless score #tr sk = #hTr sk run function rlk:player/hud/trail

# 에너지 (네모 0..32)
execute unless score #be sk = #hBe sk run function rlk:player/hud/be
execute unless score #bu sk = #hBu sk run function rlk:player/hud/bu
execute if score #hGl sk matches 1.. run function rlk:player/hud/glow_tick
execute if score #hNo sk matches 1.. run function rlk:player/hud/no_tick
execute if score #hNu sk matches 1.. run function rlk:player/hud/no_tick_bu
# 오버 드라이브(#od sk = 남은 틱)가 도는 동안의 줄: #ob = 걸음(40 = 가득, 0 = 없음)
scoreboard players set #ob sk 0
execute if score #od sk matches 1.. run function rlk:player/hud/od_n
execute unless score #ob sk = #hOb sk run function rlk:player/hud/od

# 오른쪽 아래: 보통은 베타 스킬, #pnB sk 가 1 이면 버스트 스킬(버스트 키를 누르고 있는 동안: player/sk/input 이 이 함수보다 먼저 틱마다 적는다). 버스트 스킬의 발동
#   섬광은 키를 떼어도 그 판의 그림 위에서 끝난다. #pn = 판의 종류(버스트 1000) + 쓸 수 있는지(베타 100 · 버스트는 3칸이면 100, 4칸이면 200) + 추가타를 받는 스킬 번호
scoreboard players set #pn sk 0
execute if score #pnB sk matches 1 run scoreboard players set #pn sk 1000
execute if score #flB sk matches 1 if score #flT sk matches 2.. run scoreboard players set #pn sk 1000
execute if score #pn sk matches 0 if score #be sk >= #cost sk run scoreboard players add #pn sk 100
execute if score #pn sk matches 1000 if score #bu sk matches 12.. run scoreboard players add #pn sk 100
execute if score #pn sk matches 1100 if score #bu sk matches 16.. run scoreboard players add #pn sk 100
execute if score #pn sk matches ..999 if score #gr sk matches 1.. run scoreboard players operation #pn sk += #n0 sk
execute unless score #pn sk = #hPn sk run function rlk:player/hud/panel
# 우클릭을 기다리는 숫자
execute unless score #slot sk = #hSl sk run function rlk:player/hud/sel
# 추가타 유예: 남은 만큼의 고리(8조각). #ar = 스킬 × 10 + 조각
scoreboard players set #ar sk 0
execute if score #gr sk matches 1.. run function rlk:player/hud/arc_n
execute unless score #ar sk = #hAr sk run function rlk:player/hud/arc
# 발동 섬광: 스킬의 자리 × 10 + 단계(0..2), 버스트 스킬(#flB sk 1)은 + 100
execute if score #flT sk matches 1.. run scoreboard players remove #flT sk 1
scoreboard players set #fl sk 0
execute if score #flT sk matches 1.. run function rlk:player/hud/flash_n
execute unless score #fl sk = #hFl sk run function rlk:player/hud/flash

scoreboard players add #hT sk 1
execute if score #hT sk matches 10.. run scoreboard players set #hS sk 1
execute if score #hS sk matches 1 run function rlk:player/hud/send
