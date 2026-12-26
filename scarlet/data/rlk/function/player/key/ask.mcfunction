# 눌린 입력이 버스트 키인지 SPACE 인지 보는 동안 매 틱 (@s = 플레이어; player/key/run). 고른 칸 #ix sk 는 앞 틱의 끝에 적힌 값이다(player/sk/input)
scoreboard players add #kQt view 1
execute unless score #ix sk = #kQs view run return run function rlk:player/key/ask_slot
# 네 틱 동안 그대로다: 칸을 옮기지 않는 키다
execute if score #kQt view matches 5.. run function rlk:player/key/ask_same
