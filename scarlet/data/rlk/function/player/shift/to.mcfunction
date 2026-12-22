# 몸을 지금 위치로 옮긴다 (아무나, positioned 몸이 설 자리 — 부른 쪽이 빈자리인지 본 뒤): 아바타는 NBT 의 Pos 를 적는다(그 틱에 1틱짜리 움직임으로
# 나간다). 개발자 모드의 몸은 플레이어 자신이라 NBT 로 못 적는다 → tp
execute if entity @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:player/shift/put
execute unless entity @e[tag=rlk_av,limit=1] run tp @e[tag=rlk_body,limit=1] ~ ~ ~
