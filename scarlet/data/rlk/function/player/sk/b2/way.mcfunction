# (매크로 f) 떨어질 자리까지의 가로 거리 → #hx · #hz (칸 × 10000; player/sk/b2/air): 고른 적이 있으면 그 적의 1.8칸 앞, 없으면 몸 앞 f 칸
data remove storage rlk:skill p
data remove storage rlk:skill q
$execute unless entity @e[tag=rlk_sk_tg,limit=1] at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^$(f) summon minecraft:marker run function rlk:player/sk/b2/at
execute at @e[tag=rlk_sk_tg,limit=1] facing entity @e[tag=rlk_av,limit=1] feet rotated ~ 0 positioned ^ ^ ^1.8 summon minecraft:marker run function rlk:player/sk/b2/at
data modify storage rlk:skill q set from storage rlk:skill p
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:player/sk/b2/at
execute store result score #hx sk run data get storage rlk:skill q[0] 10000
execute store result score #n sk run data get storage rlk:skill p[0] 10000
scoreboard players operation #hx sk -= #n sk
execute store result score #hz sk run data get storage rlk:skill q[2] 10000
execute store result score #n sk run data get storage rlk:skill p[2] 10000
scoreboard players operation #hz sk -= #n sk
