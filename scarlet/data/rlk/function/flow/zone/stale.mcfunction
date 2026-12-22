# 다른 세대의 자리 표시 몹 (@s): 조용히 치운다(머리 위 체력바 · 마름모 줄은 몹 공통층 · 균형치가 주인 없는 것을 지운다)
data merge entity @s {Silent:1b}
execute at @s run tp @s ~ -250 ~
kill @s
