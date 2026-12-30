# F = 패링 (@s = 플레이어, at @s; player/def/input: 새로 누른 F). 받은 F 는 지금 틱(#now cb)을 parAt 에 찍고, parLk 까지 다시 받지 않는다(패링의 쿨타임 #parGap: player/def/press;
# 막았거나 늦게 누른 것이면 #parChain). 그 사이에 누른 F 는 player/def/early 로 간다. 판정은 맞는 순간(player/def/judge).
# 꾹 누르고 있어도 한 번이다(player/key/swap 이 되풀이를 거른다). 막는 동안의 느린 걸음은 player/def/slow
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
# 움직임이 잠긴 동작(스킬 시전 등, pmMoveLock) 중에는 받지 않는다(닷지와 같음: 그 동작을 끊지 않게)
execute if score @s pmMoveLock matches 1 run return 0
execute unless score @s parHit matches -2147483648.. run function rlk:player/def/reset
# 누른 F 를 모두 센다(#parF cb): 라이덴의 마지막 시계에서 박마다 0 으로 돌아가고, 한 박에 둘 이상 누르는 것은 박자를 따라 누르는 것이 아니다(boss/raiden/clock/free · boss/raiden/p/p3_lap1 ~ p3_lap3)
scoreboard players add #parF cb 1
execute if score #now cb < @s parLk run return run function rlk:player/def/early
function rlk:player/def/press
