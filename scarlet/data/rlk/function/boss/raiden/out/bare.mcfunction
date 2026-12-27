# 윗부분이 떨어져 나간다(@s = 몸): 안에서 다섯 손이 한 자루를 쥔 채 서 있다. 둘째 리그의 남은 조각은 스스로 가라앉고, 같은 틱에 셋째 리그가 p3_ready 의 0틱을 보인다
execute at @s run function rlk:boss/raiden/rig2/shed
execute at @s rotated as @s rotated ~ 0 positioned ^-1.9 ^0 ^0.5 positioned ~ 201 ~ run function rlk:boss/raiden/fx/out/splash {r:16}
execute at @s rotated as @s rotated ~ 0 positioned ^1.2 ^0 ^0.9 positioned ~ 201 ~ run function rlk:boss/raiden/fx/out/splash {r:16}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.9 ^0 ^0.5 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_sk","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~ 0 positioned ^1.2 ^0 ^0.9 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_sk","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.5 ^0 ^-1.3 positioned ~ 201 ~ run summon minecraft:marker ~ ~ ~ {Tags:["rlk_rd_p","rlk_rd_sk","rlk_room","rlk_mb_aux"]}
execute at @s rotated as @s rotated ~ 0 positioned ^-1.9 ^0 ^0.5 run function rlk:boss/raiden/fx/snd/out/crash
function rlk:boss/raiden/p3/begin
execute at @s run function rlk:boss/raiden/rig3/tick
