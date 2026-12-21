# 허기를 20으로 고정 (@s = 플레이어)
# 플레이어 foodLevel 은 /data 로 직접 못 쓰므로 saturation 효과로 채움
# round Z (레인 ZE): foodLevel 은 `food` 기준 스코어 foodC 로 읽는다(서버가 플레이어의 틱마다 foodLevel 과 같게 맞춘다; 플레이어 NBT 전체를 매 틱
# 읽지 않게). 값이 아직 없을 때(오브젝티브가 접속 중에 생긴 뒤 허기가 한 번도 바뀌지 않음)만 예전처럼 NBT 로 읽는다(player/hunger_nbt)
execute unless score @s foodC matches 0.. run return run function rlk:player/hunger_nbt
execute if score @s foodC matches ..19 run effect give @s minecraft:saturation 1 20 true
