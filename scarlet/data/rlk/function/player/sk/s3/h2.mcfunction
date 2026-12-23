# 첫 차기 (21틱): 맞은 적을 표시해 둔다(rlk_skk). 둘째도 맞으면 넉다운이다
function rlk:player/sk/fx/s3c_h1
scoreboard players operation #co sk = #c32 sk
scoreboard players set #kb sk 0
scoreboard players set #sh sk 2
scoreboard players set #mk sk 1
function rlk:player/sk/hit/kick
