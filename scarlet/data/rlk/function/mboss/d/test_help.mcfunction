# GENERATED dispatcher: rlk:<fn root>/test/help of the running boss (#mbId mb = registry n; from test/help_pattern).
execute if score #mbId mb matches 21 run return run function rlk:boss/scarlet/test/help
execute if score #mbId mb matches 22 run return run function rlk:boss/raiden/test/help
tellraw @s ["",{text:" 이 보스의 패턴 번호 목록이 없습니다.",color:"gray"}]
