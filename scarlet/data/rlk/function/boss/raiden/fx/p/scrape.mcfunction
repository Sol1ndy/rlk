# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 물에 든 날이 지나가는 한 틱: 갈라진 자국과 양옆으로 튀는 물. 날이 닿은 자리에서, 날이 가는 쪽을 보고 부른다. 세 모양이 번갈아 나온다
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/scrape_0
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/scrape_1
execute if score #rdfV tmp matches 2 run function rlk:boss/raiden/fx/e/scrape_2
function rlk:boss/raiden/fx/e/born
