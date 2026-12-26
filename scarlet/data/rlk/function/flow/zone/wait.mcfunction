# (매크로 cx cy cz r; @s = 플레이어) 몸이 공터 원 안이고 그 공터의 청크가 다 읽혀 있으면(flow/zone/ready) 그 공터의 싸움을 시작
$execute in minecraft:overworld positioned $(cx) $(cy) $(cz) unless entity @e[tag=rlk_body,distance=..$(r),limit=1] run return 0
# 공터 4 는 홍련의 말이 끝난 뒤에 시작한다(그 마지막 줄이 여는 스킬 화면은 싸우는 동안 열 수 없다). 앞질러 온 이가 빈 공터를 지나쳐 가지 않게 출구부터 닫는다
execute if score #flSt fl matches 4 if score #lsH fl matches 1 unless score #flG4 fl matches 1 run function rlk:flow/gate/set {n:4,v:1}
execute if score #flSt fl matches 4 if score #lsH fl matches 1 run return 0
# 말이 끝났어도 서 있는 동안에는 시작하지 않는다: 채팅을 열어 「[ 여기 ]」 를 누르는 중일 수 있고, 싸우는 동안에는 열리지 않는다. 걷기 시작하면 시작한다
execute if score #flSt fl matches 4 unless function rlk:flow/zone/moves run return 0
function rlk:flow/zone/ready
execute if score #ok fl matches 1 run function rlk:flow/zone/start
