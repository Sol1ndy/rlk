# 막기 (@s = 플레이어, at 몸 eyes; player/def/judge2 의 끝): F 를 누르고 있는 동안 패링의 창 밖에서 온, 패링할 수 있는 공격. 1단계 패링처럼 #parKeep1 % 만 맞고(player/take_damage → par_keep)
# 움찔 · 넘어짐 · 붉은 화면이 없다. 패링이 아니므로 에너지 · 균형치도, 다음 F 를 일찍 받는 것도 없다. 몇 번이든 막는다
scoreboard players set #parT tmp 1
# 불꽃 · 소리 · 칼이 밀리는 동작은 한 틱에 한 번(#gdH 마지막으로 막은 틱)
execute if score #gdH view = #now cb run return 0
scoreboard players operation #gdH view = #now cb
function rlk:player/def/fx/p1
execute unless score @s pmClip matches 1..4 unless score @s pmClip matches 8..12 run function rlk:char/motion/go/guard_hit
