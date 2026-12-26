# 콤보의 넷째 타가 들어왔다(on_hit, @s = 몸). 2번이면 다음은 막고 한 번씩이다
execute if score #opn rdm matches 1.. run return 0
execute if score #pat rdm matches 8 run return 0
# 빈틈이 끝나고 그 클립의 나머지를 보는 동안에도 세지 않는다: 아직 주저앉아 있는 그녀를 벤 것이다
execute if score #stg rdm matches 1.. if score #rec rdm matches ..12 run return 0
# 막고 한 번씩을 막 끝낸 뒤의 쉼에서는 세지 않는다: 같은 패턴이 잇달아 나오지 않는다
execute if score #pat rdm matches 0 if score #last rdm matches 8 run return 0
# 막고 한 번씩을 하러 다가오는 중에도 세지 않는다
execute if score #nx rdm matches 8 run return 0
execute if score #pat rdm matches 5 if score #pt rdm matches 36..48 run return 0
scoreboard players add #gr rdm 1
execute if score #gr rdm matches 2.. run scoreboard players set #gq rdm 1
