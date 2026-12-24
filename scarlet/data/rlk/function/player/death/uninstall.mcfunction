# uninstall 의 한 줄에서 (실행자 없음): 연출 중인 플레이어는 죽은 자리로(되살림과 같은 정리), 사망 공간의 글 · 버튼 · 상자 · 저장소를 지운다
execute as @a[scores={dthP=1..}] run scoreboard players set @s dead 0
execute as @a[scores={dthP=1..}] run function rlk:player/death/leave
kill @e[tag=rlk_dth]
execute in minecraft:overworld if loaded 120 195 3 run fill 113 188 0 127 202 10 minecraft:air
data remove storage rlk:death ret
data remove storage rlk:death pin
data remove storage rlk:death f
data remove storage rlk:death ptr
data remove storage rlk:death ptr0
