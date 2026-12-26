# 웅크리기 입력(버스트 키 = 왼쪽 Alt, 예전 키 설정에서는 SPACE: README 11.8)이 있는 동안의 받침 (@s = 플레이어). 바닐라는 웅크린 승객을 매 틱 탈것에서 내린다: 카메라가 아바타의 머리 속으로 떨어진다. 이 함수는 왼손의 채움 아이템(player/hotbar/off)에
# 붙은 마법 부여 rlk:seat 가 플레이어 자신의 틱에서 부른다. 내린 바로 뒤, 같은 서버 틱의 끝이라 서 있으면 내렸다가 다시 앉힌 것이 보이지 않는다.
# 움직이는 동안에는 내려진 클라이언트의 카메라가 그 틱의 나머지만큼 멈춰 화면이 조금 끊긴다(고칠 수 없다: 그래서 웅크리기를 뛰는 키에 두지 않는다)
# 컷신(제 카메라 자리에 묶여 있다) · 사망 공간과 하얀 방(그 방의 받침에 앉는다: player/death/seat) · 받침이 없는 때(개발자 모드) · 이미 앉아 있는 때에는 하지 않는다
# 쓰러지는 동안(dthP 1)과 흰 방으로 가며 화면이 하얘지는 동안(5)은 아직 이 받침이다(player/death/view): 똑같이 다시 앉힌다
execute if entity @s[tag=rlk_mb_camh] run return 0
execute if score @s dthP matches 2..4 run return 0
execute if score @s dthP matches 6.. run return 0
execute unless entity @e[tag=rlk_vseat,limit=1] run return 0
execute on vehicle run return 0
# 클라이언트가 그리는 받침은 서버의 것보다 한 틱 늦다. 지금 자리에서 앉히면 카메라가 그만큼 앞으로 튄다: 받침을 한 틱 전의 자리(몸의 자리 body1 에서 1.8칸 위: player/dash_prev)에 두고 앉힌 다음 제자리로 돌린다
data modify storage rlk:pos now set from entity @e[tag=rlk_vseat,limit=1] Pos
execute store result score #sty view run data get storage rlk:pos body1[1] 1000
scoreboard players add #sty view 1800
data modify storage rlk:pos past set from storage rlk:pos body1
execute store result storage rlk:pos past[1] double 0.001 run scoreboard players get #sty view
data modify entity @e[tag=rlk_vseat,limit=1] Pos set from storage rlk:pos past
# 한 틱 사이에 멀리 옮겨졌으면(순간이동) 지금 자리에서 앉힌다
execute at @e[tag=rlk_av,limit=1] unless entity @e[tag=rlk_vseat,limit=1,distance=..4] run data modify entity @e[tag=rlk_vseat,limit=1] Pos set from storage rlk:pos now
# 크기도 함께 정한다(view/ride_mount): 사망 공간 · 흰 방에서 돌아온 틱에 이 입력이 있었으면 크기가 아직 1 이다. 그대로 앉으면 화면이 한 칸 높은 채로 남는다
function rlk:view/ride_mount
data modify entity @e[tag=rlk_vseat,limit=1] Pos set from storage rlk:pos now
# 클라이언트는 탈것에 앉을 때마다 액션바를 비운다(탑승 안내의 자리): HUD 나 떠 있는 대사를 곧바로 다시 보낸다
execute unless score @s hudHold matches 1.. run return run function rlk:player/hud/send
execute if score #tkA sk matches 1 run function rlk:view/talk/send
