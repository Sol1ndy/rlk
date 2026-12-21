# Ends a test fight at once without any hook (mboss/cleanup: no reward hook, no flow/on_clear, no flow/on_death); the
# player stays where they are.
execute unless score #mbTest mb matches 1 run return run tellraw @s [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"진행 중인 보스 테스트가 없습니다.",color:"gray",bold:false}]
function rlk:mboss/test/end
tellraw @a[tag=player] [{text:"[보스 테스트] ",color:"#E0703A",bold:true},{text:"보스 테스트를 끝냈습니다.",color:"gray",bold:false}]
