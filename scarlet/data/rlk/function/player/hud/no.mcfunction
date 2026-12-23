# (@s = 플레이어) 에너지가 모자라 스킬이 나가지 않음: BE 줄이(#hNb sk 1 이면 BU 줄이) 8틱 동안 붉게 깜빡이고, 낮은 소리. #hNb 는 부르는 쪽이 먼저 적고, 여기서 0 으로 되돌린다
execute if score #hNb sk matches 1 run scoreboard players set #hNu sk 9
execute unless score #hNb sk matches 1 run scoreboard players set #hNo sk 9
scoreboard players set #hNb sk 0
playsound minecraft:block.dispenser.fail player @s ~ ~ ~ 0.5 1.4
