# Give up this attempt: the fight never ran (sp/won: no hook, the arena forceload goes).
scoreboard players set #mbFail mb 0
scoreboard players set #mbLd mb 0
scoreboard players set #mbKilled mb 0
scoreboard players set #spWait mb 0
tellraw @a[tag=player] [{text:"[보스] ",color:"#E0703A",bold:true},{text:"보스를 불러오지 못해 전투를 취소했습니다.",color:"gray",bold:false}]
function rlk:mboss/sp/won
