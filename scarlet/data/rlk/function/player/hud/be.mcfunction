# 베타 에너지(#be sk)가 바뀜. 늘었으면 새로 찬 칸이 5틱 동안 반짝인다
execute store result storage rlk:hud a.n int 1 run scoreboard players get #be sk
function rlk:player/hud/be_set with storage rlk:hud a
execute if score #hBe sk matches 0.. if score #be sk > #hBe sk run function rlk:player/hud/be_glow with storage rlk:hud a
scoreboard players operation #hBe sk = #be sk
scoreboard players set #hS sk 1
