# 갑주가 번개가 되어 하늘로 돌아간다(@s = 몸): 하얀 화면 아래에서 맨몸이 바닥에 선다
function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:3,out:6}
function rlk:mboss/bars_off
execute at @s run tp @s ~ 201 ~
function rlk:boss/raiden/out/aside
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/ghost2/out
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/rise
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/crack {r:6}
execute at @s run function rlk:boss/raiden/fx/snd/sky
execute at @s run function rlk:boss/raiden/fx/snd/rise
execute at @s run function rlk:boss/raiden/fx/snd/p2/away
execute at @s run function rlk:boss/raiden/out/body
