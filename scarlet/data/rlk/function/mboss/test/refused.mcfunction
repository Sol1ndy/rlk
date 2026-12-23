# (macro id) Why sp/start refused a test start (its checks, in its order).
execute unless entity @a[tag=player,limit=1] run return run tellraw @a [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"player 태그를 가진 플레이어가 없습니다.",color:"gray",bold:false}]
execute if score #mbOn mb matches 1 run return run tellraw @a[tag=player] [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"이미 보스 전투가 진행 중입니다.",color:"gray",bold:false}]
execute if score #spWait mb matches 1 run return run tellraw @a[tag=player] [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"보스 전투를 준비하는 중입니다.",color:"gray",bold:false}]
execute unless score #fieldBuilt field matches 1 run return run tellraw @a[tag=player] [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"맵을 짓는 중입니다. 다 지어진 뒤에 다시 시작하세요.",color:"gray",bold:false}]
$execute unless data storage rlk:mboss sbyid.$(id) run return run tellraw @a[tag=player] [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"그런 보스가 없습니다: $(id)",color:"gray",bold:false}]
