# 싸움이 끝났다(부르는 이 없음; flow/op/done_h): 이긴 것으로 치지 않고 거둔다. 스토리에서는 flow/door/won 이 거두고 이어 간다
# 거두면 몸이 죽는다: 게임이 20틱 뒤에 피우는 연기가 그녀가 있던 자리에 보이지 않게 먼저 멀리 아래로 보낸다(mboss/death_finish 처럼)
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run tp @s ~ -250 ~
execute if score #mbTest mb matches 1 run return run function rlk:mboss/test/end
execute if score #flBs fl matches 1 run return run function rlk:flow/door/won
function rlk:mboss/cleanup
