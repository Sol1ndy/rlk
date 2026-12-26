# (매크로 n, s, c) 글자 하나를 잇는다. 이름에 있을 수 없는 글자면(adv 에 없음) 건너뛴다
$execute unless data storage rlk:talk adv."$(c)" run return 0
$data modify storage rlk:talk nm.n set value "$(n)$(c)"
$data modify storage rlk:talk nm.s set value "$(s)$(c)"
$execute store result score #tkZ sk run data get storage rlk:talk adv."$(c)"[0]
scoreboard players operation #tkW sk += #tkZ sk
$execute store result score #tkZ sk run data get storage rlk:talk adv."$(c)"[1]
scoreboard players operation #tkX sk += #tkZ sk
scoreboard players add #tkX sk 12
scoreboard players add #tkL sk 1
