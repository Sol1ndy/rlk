# Removes the body without a kill: mboss/main ends the fight as cancelled on the next tick (sp/won: no hook).
execute unless entity @e[tag=rlk_mb_body,limit=1] run return run tellraw @s [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"진행 중인 보스 전투가 없습니다.",color:"gray",bold:false}]
kill @e[tag=rlk_mb_body]
tellraw @s [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"보스를 처치 없이 없앴습니다(취소 경로).",color:"gray",bold:false}]
