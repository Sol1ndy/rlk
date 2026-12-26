# 'player' 가 둘이 되었다 (실행자 없음; tick, 태그를 지우기 바로 앞): 혼자 남아 플레이어가 된 이가 있는데 먼저 있던 이가 제 태그를 가지고 돌아왔다. 태그를 잃으면
# 팩의 고리가 아무에게도 돌지 않으므로, 화면과 몸에 걸려 있던 것(장면 · 검은 화면 · 색 · 사망 공간 · 작은 크기 · 중력 없음 · 투명)을 여기서 모두 푼다: 둘 다 보통의 플레이어다.
# 이야기는 그 자리에서 기다리고, 한 명만 남으면 그가 이어 간다(player/join/claim → flow/on_join)
execute if score #stOn st matches 1 run function rlk:story/away
execute as @a[tag=player,scores={dthP=1..}] run scoreboard players set @s dead 0
execute as @a[tag=player,scores={dthP=1..}] run function rlk:player/death/leave
function rlk:boss/scarlet/fx/hud/clear
execute as @a[tag=player] run function rlk:char/motion/control/unlock
execute as @a[tag=player] run function rlk:view/post/clear
execute as @a[tag=player] run function rlk:view/post/grade_off
execute as @a[tag=player] run function rlk:view/teardown
tag @a remove rlk_body
