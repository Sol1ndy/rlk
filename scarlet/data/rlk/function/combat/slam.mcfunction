# 4타의 칼끝이 땅을 치는 자리 (@s = 플레이어, at 몸 앞 1.9칸; combat/strike): 먼지 · 불꽃 · 낮은 울림. 맞았는지와 상관없다
particle minecraft:cloud ~ ~ ~ 0.35 0.04 0.35 0.05 9 normal @a[tag=player]
particle minecraft:crit ~ ~0.15 ~ 0.3 0.1 0.3 0.35 14 normal @a[tag=player]
playsound minecraft:entity.generic.small_fall player @a[tag=player] ~ ~ ~ 0.7 0.7
