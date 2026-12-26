# 떨어질 자리를 잠근다(@s = 몸): 아바타의 1.9칸 앞, 지금 떠 있는 쪽. 설 수 없으면 곧게 떨어진다
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_lock","rlk_room","rlk_mb_aux"]}
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^1.9 positioned ~ 201 ~ if function rlk:mboss/mv/ok run tp @e[type=minecraft:marker,tag=rlk_rd_lock,limit=1] ~ ~ ~
