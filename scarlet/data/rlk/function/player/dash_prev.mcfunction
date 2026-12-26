# @s = 몸(rlk_body)의 자리에 방금 세운 표식 (rlk:tick 의 끝). 닷지 방향용 이전 위치(다음 틱 델타): 플레이어의 dashPX / dashPZ = 몸의 x / z × 100. body1 = 그 한 틱 전의 자리(view/seat_again)
data modify storage rlk:pos body1 set from storage rlk:pos body
data modify storage rlk:pos body set from entity @s Pos
execute store result score @a[tag=player] dashPX run data get storage rlk:pos body[0] 100
execute store result score @a[tag=player] dashPZ run data get storage rlk:pos body[2] 100
kill @s
