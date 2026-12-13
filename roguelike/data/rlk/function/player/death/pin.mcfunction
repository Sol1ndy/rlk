# 쓰러진 몸을 그 자리에 (@s = 플레이어, macro: x z = player/death/pin_set 이 적은 자리; 1단계 매 틱). 몹이 밀어도 가로로는 그 자리로 돌아온다
# (세로는 그대로라 공중에서 죽으면 떨어져 닿는다). 3칸 넘게 벗어났으면 밖에서 옮긴 것(lobby/tp · room/fall …): 그 자리를 새 기준으로
$execute as @e[tag=rlk_av,limit=1] at @s positioned $(x) ~ $(z) if entity @s[distance=0.02..3] run function rlk:player/death/pin_back {x:$(x),z:$(z)}
$execute as @e[tag=rlk_av,limit=1] at @s positioned $(x) ~ $(z) unless entity @s[distance=..3] run function rlk:player/death/pin_set
