# 이야기의 처음 (@s = 플레이어, 맵의 스폰에 섰다; flow/intro 의 끝). 문의 소용돌이를 다시 세우고, 이 세계에서 아직 고르지 않은 설정(스킨 #opSk · 난이도 #opLv opt)이 있으면
# 묻고(이야기 1: flow/op/ask), 이미 골랐으면(rlk:reset) 바로 검은 화면을 지나 장면 a 로
function rlk:field/door/reset
scoreboard players set #opE fl 0
scoreboard players set #opT fl 0
scoreboard players set #opW fl 0
scoreboard players set #flSy fl 1
execute if score #opSk opt matches 1 if score #opLv opt matches 1 run function rlk:flow/op/a
