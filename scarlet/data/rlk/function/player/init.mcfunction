# 플레이어 초기화 (@s = 플레이어)
# 바닐라 체력은 1024(상한) 고정: 피격 감지용이고 화면의 하트는 리소스팩으로 가린다. 실제 체력은 curHealth / maxHealth
attribute @s minecraft:max_health base set 1024
scoreboard players set @s vhp 1024
attribute @s minecraft:movement_speed base set 0.1
attribute @s minecraft:attack_speed base set 4
# 공격력: 실제 데미지는 전투 시스템이 담당 -> 바닐라는 트리거용 최소값
attribute @s minecraft:attack_damage base set 0.01
attribute @s minecraft:armor base set 0

# 내부값
scoreboard players set @s atkCD 0
scoreboard players set @s devMode 0
scoreboard players set @s comboStep 0
scoreboard players set @s cboIdle 0
scoreboard players set @s dead 0
execute unless score @s pid matches 1.. run function rlk:player/assign_pid
# 닷지 · 패링(시각 도장은 먼 과거로: 창이 열려 있지 않음)
scoreboard players set @s dashCool 0
scoreboard players set @s dashInvT 0
scoreboard players set @s dashMoveT 0
function rlk:player/def/reset
# 베타 스킬 · 넉다운의 상태와 에너지
function rlk:player/sk/respawn
scoreboard players set @s hudHold 0
# 캐릭터
function rlk:char/player_init
scoreboard players set @s init 1
# 고정 스탯(player/stats) + 체력 완충
function rlk:player/stats
scoreboard players operation @s curHealth = @s maxHealth
scoreboard players operation @s hpMaxPrev = @s maxHealth
effect give @s minecraft:instant_health 1 20 true
