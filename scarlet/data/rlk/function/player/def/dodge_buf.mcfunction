# 선입력한 닷지 (@s = 플레이어, at @s; player/def/input, dgBuf 1 이상): 재사용 대기가 끝난 첫 틱에 닷지한다. 잠긴 동안(사망 · 연출)은 key_dodge 가 막는다
# 박자가 세계를 멈춘 틱(#btHold cb)에는 재사용 대기처럼 이 기억도 흐르지 않는다(퍼펙트 패링의 멈춤에 누른 닷지가 잊히지 않게)
execute unless score #btHold cb matches 1 run scoreboard players remove @s dgBuf 1
execute if score @s dashCool matches 1.. run return 0
# 스킬이 풀릴 때까지 기다린다(player/dash 가 다시 기억하면 끝없이 이어진다)
execute if score @s pmMoveLock matches 1 run return 0
scoreboard players set @s dgBuf 0
function rlk:player/def/key_dodge
