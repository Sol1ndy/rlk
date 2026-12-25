# @s = 키트가 스스로 돌리는 소품(boss/scarlet/fx/e/anim): 원반은 세 틱마다 90도, 큰 꽃잎은 스무 틱마다 흔들린다
scoreboard players set #sR cb 3
execute if entity @s[tag=rlk_hr_fxa_p] run scoreboard players set #sR cb 20
scoreboard players operation #sC cb = #at hrFx
scoreboard players operation #sC cb %= #sR cb
scoreboard players operation #sR cb -= #sC cb
