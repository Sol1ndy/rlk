# 문 앞에서 SPACE 를 기다린다 (이야기 6; @s = 살아 있는 플레이어, at @s; flow/door/tick): 몸이 문 가까이 있고 대체로 그쪽(북쪽)을 보는 동안 키의 그림이 서고, 누르면 들어간다
# 문 가까이 오면 일심정토의 땅을 미리 읽혀 두고 멀어지면 놓아준다
scoreboard players set #gtW fl 0
execute in minecraft:overworld if entity @e[tag=rlk_body,x=882,y=199,z=98,dx=17,dy=8,dz=16,limit=1] run scoreboard players set #gtW fl 1
execute if score #gtW fl matches 1 unless score #opF fl matches 1 run function rlk:flow/op/plane_on
execute if score #gtW fl matches 0 if score #opF fl matches 1 run function rlk:flow/op/plane_off
execute unless entity @s[y_rotation=110..250] run scoreboard players set #gtW fl 0
execute if score #gtW fl matches 0 run return run function rlk:flow/door/key_off
# 그림이 선 동안 스페이스바는 뛰기가 아니다(view/move; 뗀 뒤에 풀린다). 먼저 뜬 글이 있으면 그것이 끝난 뒤에 선다
scoreboard players set #gtN fl 1
scoreboard players set #kdJ sk 1
execute unless score #tkA sk matches 1 run function rlk:view/talk/key/space
# 한 번 뗀 뒤의 누름만 듣는다(뛰면서 온 것 · 장면을 건너뛰려고 누르고 있던 것)
execute unless predicate rlk:in_jump run return run scoreboard players set #gtA fl 1
execute unless score #gtA fl matches 1 run return 0
# 스킬 · 넉다운 · 박자가 끝난 뒤에
function rlk:settings/may
execute if score #wdMay tmp matches 1 run function rlk:flow/door/enter
