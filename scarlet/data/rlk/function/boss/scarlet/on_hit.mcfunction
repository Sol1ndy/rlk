# Hook on_hit (@s = body inside combat/apply, before apply_mods; scores only): a hit while she recovers / idles feeds the
# counter trigger. HA-02: none of it while the balance groggy runs (grgT; the punish window queues no reaction).
# A6 HOOK: the skill trigger is the score #a6q hr (1 = run ai/a6 at the next fight tick, core/fp). roguelike/ set it
# here for a character skill / burst hit (#skillDmg tmp 1). 이 꾸러미에서는 아무도 세우지 않는다: A6 는 무적이 되어 등 뒤로 순간이동하는
# 회피라, 패턴을 끊는 베타 스킬과 반대다.
# 스킬: 스킬의 코어가 combat/apply 앞에서 세우고 바로 뒤에 0 으로 되돌리는 점수. #skillDmg tmp 1 = 끊고 비틀거린다, #skDown tmp 1 = 넉다운까지,
# 2 = 강제 넉다운까지(버스트 스킬), #skShield tmp <n> = 실드 게이지 n 칸. 넉다운으로 누워 있는 동안의 타격은 반격도 움찔도 부르지 않고 다시 끊지도
# 않는다. 강제 넉다운만 받는다(누운 시간을 다시 세거나, 일어나던 중이면 다시 넘어진다: core/kd/again).
execute if score #skillDmg tmp matches 1 if score #skShield tmp matches 1.. run scoreboard players operation #sks hr += #skShield tmp
execute if score @s grgT matches 1.. run return 0
execute if score #kd hr matches 1.. if score #skillDmg tmp matches 1 if score #skDown tmp matches 2.. run return run function rlk:boss/scarlet/core/skc/hit
execute if score #kd hr matches 1.. run return 0
execute if score #skillDmg tmp matches 1 run return run function rlk:boss/scarlet/core/skc/hit
execute if score #pat hr matches 0 if score #ph hr matches 1 run function rlk:boss/scarlet/core/hit_rec
execute if score #pat hr matches 0 if score #ph hr matches 7 run function rlk:boss/scarlet/core/hit_rec
