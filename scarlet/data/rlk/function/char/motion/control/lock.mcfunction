# 동작 잠금 (@s = 플레이어): 스킬과 넉다운 동안 걷기 · 점프 · 공격 · 패링 · 닷지를 막는다. go/<클립> 이 풀므로(release) 그 뒤에 부르고, 전진(player/sk/step)은
# 이 뒤에 부른다(stepT 를 0 으로 한다). 속성은 플레이어가 몸일 때(개발자 모드)만: 아바타는 쓰지 않고, 걷는 속도 0 은 화면을 당겨 보이게 한다
scoreboard players set @s pmMoveLock 1
scoreboard players set @s stepT 0
scoreboard players set @s dashMoveT 0
execute if entity @s[tag=rlk_body] run attribute @s minecraft:movement_speed modifier remove rlk:motion_hold
execute if entity @s[tag=rlk_body] run attribute @s minecraft:movement_speed modifier add rlk:motion_hold -1 add_multiplied_total
execute if entity @s[tag=rlk_body] run attribute @s minecraft:jump_strength modifier remove rlk:motion_hold
execute if entity @s[tag=rlk_body] run attribute @s minecraft:jump_strength modifier add rlk:motion_hold -1 add_multiplied_total
function rlk:view/stop_h
