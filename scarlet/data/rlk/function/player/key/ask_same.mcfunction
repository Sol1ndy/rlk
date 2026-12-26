# 누른 뒤 네 틱 동안 고른 칸이 그대로다 (@s = 플레이어; player/key/ask): SPACE 다. 다만 다음은 가릴 수 없다: 버스트 키의 칸이 앞에서부터 골라져 있었다 · 버스트 키에 칸이 걸려 있지 않은 것 같다(#layS sk 0 이하) ·
# 점프가 SPACE 인 설정이다(#kyL 0 · 2: 달리기와 웅크리기는 SPACE 가 아니다)
scoreboard players operation #kT view = #kQ view
scoreboard players set #kQ view 0
execute if score #kT view matches 3 run return 0
execute if score #kQs view matches 2 unless score #lay sk matches ..-2 run return 0
execute if score #kQs view matches 8 if score #lay sk matches ..-2 run return 0
execute if score #kyP opt matches 0..1 unless score #layS sk matches 1.. run return 0
# 점프가 SPACE 인데 아직 모르면 혼자 온 달리기는 버스트 키다(칸을 걸지 않은 예전 설정)
execute if score #kyL opt matches 0 if score #kT view matches 2 unless score #kyP opt matches 0..1 run return run function rlk:player/key/alt_p
execute if score #kyL opt matches 0 run return 0
execute if score #kyL opt matches 2 run return 0
# 아는 것과 어긋나는데 숫자의 칸이 골라져 있었으면 무르게 친다: 같은 버스트 스킬을 잇달아 쓰려고 버스트 키와 그 숫자를 같은 순간에 누른 것일 수도 있다(player/sk/in/still)
execute if score #kyP opt matches 1 if score #kyQ opt matches 4.. if score #kT view matches 1 if score #kQs view matches 2..9 unless score #kQs view matches 5..7 run return run scoreboard players set #kyQ opt 3
execute if score #kyP opt matches 0 if score #kyQ opt matches 4.. if score #kT view matches 2 if score #kQs view matches 2..9 unless score #kQs view matches 5..7 run return run scoreboard players set #kyQ opt 3
# 처음 알아낸 누름은 이미 떼었어도 지금 누른 것으로 친다(space)
execute unless score #kyP opt matches 0..1 run scoreboard players set #kSl view 1
execute if score #kT view matches 1 run return run function rlk:player/key/alt_p
function rlk:player/key/alt_n
