# rlk:pos p = 아바타의 지금 자리 [x, y, z] (rlk:util/pos_at)
data remove storage rlk:pos p
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:util/pos_at
