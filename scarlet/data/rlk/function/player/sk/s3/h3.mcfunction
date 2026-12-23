# 둘째 차기 (37틱)
function rlk:player/sk/fx/s3c_h2
scoreboard players operation #co sk = #c32 sk
scoreboard players set #kb sk 200
scoreboard players set #sh sk 2
scoreboard players set #dn sk 2
function rlk:player/sk/hit/kick
tag @e[tag=rlk_skk] remove rlk_skk
execute if score #skHit sk matches 1.. run scoreboard players set @s pmHs 2
