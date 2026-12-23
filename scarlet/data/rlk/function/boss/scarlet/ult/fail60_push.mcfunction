# Round X (x_brief ruling 1, cause 6; position = her landing point, the same tick as ult/fail60): a player within
# 4 b goes straight away from it to 5 b in 3 t (the framework's push ring:
# collision-checked, never into a live hazard). It was centred on the player: a player at the centre goes toward the arena
# start, through her when they faced it.
function rlk:mboss/push/ring {r:40,to:50,kb:3}
# 강한 타격이므로 플레이어가 넘어진다. player/hit_in 을 거치지 않는 피해(mboss/pl_dot)라 따로 부른다. 맞은 곳의 출처를 홍련이 내려앉은 이 자리에
# 두고 플레이어 쪽을 보게 한다: 넘어지는 쪽과 밀리는 쪽이 같아야 두 움직임이 싸우지 않는다. 피해가 들어가지 않았으면(#mbDotDmg 0) 넘어지지 않는다.
kill @e[type=minecraft:marker,tag=rlk_plkb_source]
summon minecraft:marker ~ ~ ~ {Tags:["rlk_plkb_source"]}
execute as @e[type=minecraft:marker,tag=rlk_plkb_source,limit=1] at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #mbDotDmg mb matches 1.. as @a[tag=player,limit=1,scores={dead=0}] at @s run function rlk:player/kd/force
kill @e[type=minecraft:marker,tag=rlk_plkb_source]
