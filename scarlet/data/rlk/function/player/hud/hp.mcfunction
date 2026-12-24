# HP 네모 수가 바뀜(#n sk). 4분의 1 아래면 붉게
scoreboard players operation #hHp sk = #n sk
# 붉은 네모(잃은 체력)도 이 틱에 다시: 맞은 뒤 12틱은 그 끝(#tr sk)이 그대로라 스스로는 다시 그리지 않는다
scoreboard players set #hTr sk -1
scoreboard players set #hS sk 1
execute store result storage rlk:hud a.n int 1 run scoreboard players get #n sk
function rlk:player/hud/hp_set with storage rlk:hud a
execute if score #n sk matches 31.. run data modify storage rlk:hud v.extra[9].color set value "#FEFF00"
execute if score #n sk matches ..30 run data modify storage rlk:hud v.extra[9].color set value "#FEFF01"
# 그 문턱을 넘으면 화면 모서리가 붉게 뛴다
function rlk:view/post/low
