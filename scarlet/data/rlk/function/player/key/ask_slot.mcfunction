# 누른 뒤에 고른 칸이 바뀌었다 (@s = 플레이어; player/key/ask): 버스트 키의 칸이면 눌린 입력이 버스트 키다. 단축 바의 두 설정 가운데 어느 쪽인지는 #lay sk 가 안다(-2 이하 = (가); player/sk/in/moved)
scoreboard players set #kT view 0
execute if score #ix sk matches 2 unless score #lay sk matches ..-2 run scoreboard players set #kT view 1
execute if score #ix sk matches 8 if score #lay sk matches ..-2 run scoreboard players set #kT view 1
# 아직 모르는 동안에는 우클릭 없이 온 숫자의 칸도 버스트 키의 표시다: 둘을 같은 순간에 누르면 번호가 큰 숫자의 칸만 온다
execute unless score #kyP opt matches 0..1 if score #kT view matches 0 if score #ix sk matches 2..9 unless score #ix sk matches 5 unless score #rcG sk matches 2.. run scoreboard players set #kT view 1
execute if score #kT view matches 1 if score #kQ view matches 1 run function rlk:player/key/alt_n
execute if score #kT view matches 1 if score #kQ view matches 2 run function rlk:player/key/alt_p
scoreboard players set #kQ view 0
