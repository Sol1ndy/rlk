# 퍼펙트 닷지의 화면 효과를 건다 (@s = 플레이어; player/def/fx/pd_tick 의 0틱). 같은 효과를 rlk:pdodge 와 rlk:pdodge2 두 이름으로 두고 번갈아 건다: 효과가 아직
# 걸려 있을 때 다시 피하면(#pdN cb = 지난번에 건 쪽) 같은 이름은 뺐다 걸어도 처음부터 다시 돌지 않고, 틱을 나누면 그 사이에 밝은 화면이 한 번 비친다.
# 17틱에는 아무것도 그리지 않고, 박자의 끝(player/def/beat/end → fx/pd_off)이 뺀다: 프레임이 끊겨 시계가 몇 틱 늦어도 어두운 화면이 툭 끊기지 않는다
execute if score #pdN cb matches 1 run return run function rlk:view/post/pdodge_b
scoreboard players set #pdN cb 1
posteffect remove @s rlk:pdodge2
posteffect add @s rlk:pdodge
