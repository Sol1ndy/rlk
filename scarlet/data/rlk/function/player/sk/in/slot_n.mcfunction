# 손에 팩의 아이템이 없을 때(인벤토리가 가득 차 핫바에 남은 블록 등) 고른 칸의 번호 → #ix (@s = 플레이어; player/sk/input). 플레이어의 NBT 를 읽는 느린
# 명령이라 그때만 쓴다
execute store result score #ix sk run data get entity @s SelectedItemSlot
scoreboard players add #ix sk 1
execute if score #ix sk matches 6..7 run scoreboard players set #ix sk 5
