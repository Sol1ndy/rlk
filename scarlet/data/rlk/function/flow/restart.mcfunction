# 처음부터 (@s = 플레이어; 클리어 화면의 [처음부터] · 시험 flow/test/reset). 진행을 처음으로, 스폰 공터로, 경기장 겉모습은 기본(달)으로.
function rlk:flow/reset
scoreboard players operation @s curHealth = @s maxHealth
function rlk:flow/go with storage rlk:field map.spawn
function rlk:flow/spawnpt with storage rlk:field map.spawn
execute store result score #flJ0 fl run time query gametime
function rlk:flow/arena/look_home
function rlk:flow/say {k:"z0"}
