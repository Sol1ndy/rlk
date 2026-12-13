# macro: id. 던져진 실물(@s, 제자리)을 드롭으로 (items/ground_stray; #gsKeep tmp 1 = 크리에이티브, 2 = 개발자 모드)
# 자리: 클릭해서 버린 것과 같이 몸(rlk_body)의 발밑 — F5 시점의 플레이어는 카메라라서 던진 자리가 공중 · 벽 속일 수 있다. 몸이 없으면 떨어진 자리.
scoreboard players set #gsAt tmp 0
execute if entity @e[tag=rlk_body,limit=1] run scoreboard players set #gsAt tmp 1
$execute if score #gsAt tmp matches 1 at @e[tag=rlk_body,limit=1] run function rlk:items/drop {id:"$(id)"}
$execute if score #gsAt tmp matches 0 run function rlk:items/drop {id:"$(id)"}
# 개발자 모드: 보유 목록(rlk:pinv order)이 그대로다(player/inv/manage 가 쉬는 중) → 한 칸을 빼 둔다. 빼지 않으면 개발자 모드를 끌 때 인벤 정리가
# 「목록에는 있는데 실물이 없다 = 클릭해서 버림」으로 보고 드롭을 하나 더 만든다. (크리에이티브는 order_keep 이 이미 뺐다.)
execute unless score #gsKeep tmp matches 2 run return 0
$data modify storage rlk:pinv t1 set value "$(id)"
scoreboard players set #n1 tmp 1
data modify storage rlk:pinv sscan set from storage rlk:pinv order
data modify storage rlk:pinv order set value []
function rlk:items/order_strip_loop
