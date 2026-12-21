# @s = 플레이어 (player/health_tick: 바닐라 체력이 가득인 것을 읽지 않고 아는 틱). player/health_tick 의 뒤쪽과 같은 일
scoreboard players operation #h100 tmp = #vhp100 tmp
execute if score @s curHealth > @s maxHealth run scoreboard players operation @s curHealth = @s maxHealth
execute if score @s curHealth matches ..0 run function rlk:player/die
