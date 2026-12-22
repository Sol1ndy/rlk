# {id} (any executor; a player tagged player must exist): start the special fight <id>. Refused while a fight runs or a
# start waits for its arena, and while the map (rlk:field/build/*, the valley and this arena) is being built: the flow
# keeps the player in its hold cage then, and a fight would pull the player away from it. cur = sbyid.<id>; the arena of
# the entry is forceloaded (ar/fl_on), then sp/try.
# #spOk mb 1 when the start was accepted (the fight may still be waiting for its arena), else 0.
scoreboard players set #spOk mb 0
execute unless entity @a[tag=player,limit=1] run return run tellraw @a [{text:"[보스] ",color:"#E0703A",bold:true},{text:"player 태그를 가진 플레이어가 없습니다.",color:"gray",bold:false}]
execute if score #mbOn mb matches 1 run return run tellraw @a[tag=player] [{text:"[보스] ",color:"#E0703A",bold:true},{text:"이미 보스 전투가 진행 중입니다.",color:"gray",bold:false}]
execute if score #spWait mb matches 1 run return run tellraw @a[tag=player] [{text:"[보스] ",color:"#E0703A",bold:true},{text:"보스 전투를 준비하는 중입니다.",color:"gray",bold:false}]
execute unless score #fieldBuilt field matches 1 run return run tellraw @a[tag=player] [{text:"[보스] ",color:"#E0703A",bold:true,font:"minecraft:default"},{text:"맵을 짓는 중입니다. 다 지어진 뒤에 다시 시작하세요.",color:"gray",bold:false,font:"minecraft:default"}]
$execute unless data storage rlk:mboss sbyid.$(id) run return run tellraw @a[tag=player] [{text:"[보스] ",color:"#E0703A",bold:true},{text:"그런 보스가 없습니다: $(id)",color:"gray",bold:false}]
data remove storage rlk:mboss cur
$data modify storage rlk:mboss cur set from storage rlk:mboss sbyid.$(id)
scoreboard players set #spOn mb 1
scoreboard players set #spOk mb 1
scoreboard players set #spWaitN mb 0
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
execute store result score #mbAr mb run data get storage rlk:mboss cur.ar
execute in minecraft:overworld run function rlk:mboss/ar/fl_on
function rlk:mboss/sp/try
