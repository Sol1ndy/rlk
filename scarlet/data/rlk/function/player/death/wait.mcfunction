# (매크로 x y z; @s = 플레이어) 돌아갈 자리의 청크가 읽혀 있지 않으면 #dthWt 1: 한 틱 더 기다린다(player/death/p3). 기다리지 않고 가면
# 죽은 자리를 거쳐 가게 되고(player/death/out), 읽히지 않은 청크에 들어간 아바타 · 표식을 잃는다
$execute in minecraft:overworld positioned $(x) $(y) $(z) if loaded ~ ~ ~ run return 0
scoreboard players set #dthWt tmp 1
function rlk:player/death/fade_hold
