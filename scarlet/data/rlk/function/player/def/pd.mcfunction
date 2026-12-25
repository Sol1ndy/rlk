# @s = 플레이어, at 몸 eyes. 퍼펙트 닷지(닷지를 누른 지 #dgPW 틱 안에 맞을 공격, 모든 적): 피해 없음. 닷지 한 번에 효과 한 번
# (붉은 화면 · 잔상 · 소리; player/def/pd_go)과 재사용 대기 돌려받기 한 번(player/def/dg_refund). 갈 쪽(player/dodge/way)이 먼저다: 동작이 그쪽을 따른다
scoreboard players set #dodged tmp 1
scoreboard players set #pdg tmp 1
execute unless score @s dgAt = #dgRf cb run function rlk:player/dodge/way
execute unless score @s dgRw = @s dgAt run function rlk:player/def/pd_go
execute unless score @s dgAt = #dgRf cb run function rlk:player/def/dg_refund
