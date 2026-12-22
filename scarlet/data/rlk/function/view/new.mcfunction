# 아바타가 없는 틱 (@s = 플레이어; view/tick): 플레이어 자리에 새로 만든다. 받침에 탄 채로 잃었으면(지워짐 · 먼 순간이동 뒤 아직 읽히지 않은 청크)
# 플레이어는 아바타보다 2칸 넘게 위에 있으므로, 받침의 자리에서 아바타의 키(1.8칸)만큼 아래에 — 위에서 떨어지거나 나뭇잎에 끼지 않게
scoreboard players set #pr view 0
execute on vehicle if entity @s[tag=rlk_vseat] run scoreboard players set #pr view 1
execute if score #pr view matches 1 on vehicle at @s positioned ~ ~-1.795 ~ unless block ~ ~0.1 ~ #rlk:dash_pass run scoreboard players set #pr view 0
execute if score #pr view matches 0 at @s run return run function rlk:view/spawn
execute on vehicle at @s positioned ~ ~-1.795 ~ as @a[tag=player,limit=1] run function rlk:view/spawn
