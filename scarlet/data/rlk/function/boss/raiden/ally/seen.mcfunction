# 플레이어의 오른쪽 제자리: 화면에서 본 것. 라이덴이 화면의 가운데에 없어도 그녀는 카메라의 바로 앞에 서지 않고, 막을 소용돌이는 화면의 옆에 열린다. 등 뒤의 것을 막는 패턴에서는 그 틀이 조금 돌아 있다(FRAMES). 거기에 설 수 없으면 라이덴 쪽에서 본 오른쪽 -> 1(표식 TO), 아니면 실패
execute if score #pat rdm matches 48 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-35 0 positioned ^-2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
execute if score #pat rdm matches 49 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-35 0 positioned ^-2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
execute if score #pat rdm matches 56 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-10 0 positioned ^-2.2 ^ ^-1 if function rlk:boss/raiden/ally/room run return 1
execute if function rlk:boss/raiden/ally/side run return 1
# 라이덴이 거기 있으면: 조금 더 멀리, 그다음은 왼쪽으로 돌린 틀에서
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~0 0 positioned ^-2.7 ^ ^-1.5 unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,distance=..2] if function rlk:boss/raiden/ally/room run return 1
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @a[tag=player,limit=1] rotated ~-45 0 positioned ^-2.2 ^ ^-1 unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1,distance=..2] if function rlk:boss/raiden/ally/room run return 1
return run function rlk:boss/raiden/ally/right
