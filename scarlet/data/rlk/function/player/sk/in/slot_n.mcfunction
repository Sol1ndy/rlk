# 손에 팩의 아이템이 없을 때(인벤토리가 가득 차 핫바에 남은 블록 등) 고른 칸의 번호로 스킬 번호를 읽는다 → #slot (@s = 플레이어; player/sk/input). 플레이어의
# NBT 를 읽는 느린 명령이라 그때만 쓴다
execute store result score #sn tmp run data get entity @s SelectedItemSlot
scoreboard players set #slot sk 0
execute if score #sn tmp matches 0..3 run scoreboard players operation #slot sk = #sn tmp
execute if score #sn tmp matches 0..3 run scoreboard players add #slot sk 1
