# (매크로 x y z: 맵의 arena.respawn) 클리어 뒤(단계 7) 경기장 틈 밖 입구까지 걸어 나왔으면 다시 도전할 수 있게: 단계 5, 경기장 겉모습은 기본(달)으로.
# 다시 걸어 들어가면 홍련전이 처음부터(flow/arena/tick). 다시 하기 트리거(flow/retry)도 그대로 듣는다
$execute in minecraft:overworld positioned $(x) $(y) $(z) unless entity @e[tag=rlk_body,distance=..8,limit=1] run return 0
scoreboard players set #flSt fl 5
scoreboard players set #flW fl 0
function rlk:flow/arena/look_home
