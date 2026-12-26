# 화면 효과(post effect, tools/build_post_fx.py)를 모두 끈다 (@s = 플레이어). 걸린 목록은 서버의 플레이어 데이터에 남아 다시 접속해도 이어지므로,
# 연출이 끊기는 모든 길에서 부른다: 잠금이 풀릴 때(mboss/cam/release) · 연출의 취소(seq/*/cancel)와 건너뛰기(seq/*/skip) · 싸움의 끝(mboss/cleanup_fight) ·
# 사망(player/death/start) · 재접속(player/join/rejoin) · rlk:reset · rlk:uninstall. 제 때에 끝나는 효과는 건 쪽이 이름으로 뺀다
# 낮은 체력의 화면도 함께 꺼진다: HP 를 마지막에 그린 값을 비워, HUD 가 다시 돌 때 아직 낮으면 다시 건다(player/hud/hp → view/post/low)
posteffect clear @s
# 플레이 화면의 색(view/post/grade)은 이 틱에 바로 다시 건다: 화면 효과의 목록은 틱이 끝날 때 한 번 나가므로 그 사이의 화면은 없다. 장면이 잡고 있으면 그 장면의 색이 있다(태그 없는 손님에게는 색이 없다)
scoreboard players set #pgS view 0
scoreboard players set #low sk 0
scoreboard players set #hHp sk -1
execute if entity @s[tag=player,tag=!rlk_mb_camh] run function rlk:view/post/grade_want
execute if entity @s[tag=player,tag=!rlk_mb_camh] run function rlk:view/post/grade_now
# 패턴이 바꾼 시야(view/post/fov)도
attribute @s minecraft:movement_speed modifier remove rlk:pat_fov
