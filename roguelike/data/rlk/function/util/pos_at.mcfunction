# round Z (레인 ZE). 어떤 엔티티의 자리를 그 엔티티의 NBT 를 읽지 않고 얻는다:
#   data remove storage rlk:pos p
#   execute at <엔티티> summon minecraft:marker run function rlk:util/pos_at
#   → storage rlk:pos p = [x, y, z] (엔티티가 없으면 p 가 없다 → 뒤의 data get 은 예전의 실패한 읽기처럼 0)
# @s = 방금 그 자리에 세운 표식(같은 틱에 지운다: 클라이언트로 가지 않는다). 아바타는 리그 디스플레이를 태우고 있어 NBT 읽기 한 번이
# 그 전부를 직렬화한다(100 µs 안팎); 표식의 NBT 는 몇 µs.
data modify storage rlk:pos p set from entity @s Pos
kill @s
