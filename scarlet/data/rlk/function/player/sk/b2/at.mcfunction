# 표식의 자리를 저장소로 읽고 지운다 (@s = 방금 만든 표식; player/sk/b2/way)
data modify storage rlk:skill p set from entity @s Pos
kill @s
