# 공터 4 에서 싸우는 동안 두 에너지가 5틱에 네모 하나씩 찬다 (@s = 플레이어; flow/zone/tick): 스킬 여덟을 모두 써 볼 수 있게. 공터를 깨면 멈추고, 찬 만큼은 남는다
scoreboard players add #flEn fl 1
execute if score #flEn fl matches ..4 run return 0
scoreboard players set #flEn fl 0
scoreboard players add #be sk 1
scoreboard players operation #be sk < #enMax sk
scoreboard players add #bu sk 1
scoreboard players operation #bu sk < #enMax sk
