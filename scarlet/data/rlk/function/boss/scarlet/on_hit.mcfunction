# Hook on_hit (@s = body inside combat/apply, before apply_mods; scores only): a hit while she recovers / idles feeds the
# counter trigger. HA-02: none of it while the balance groggy runs (grgT; the punish window queues no reaction).
# A6 HOOK: the skill trigger is the score #a6q hr (1 = run ai/a6 at the next fight tick, core/fp). roguelike/ set it
# here for a character skill / burst hit (#skillDmg tmp 1); this pack has no skills, so NOTHING sets it now. A future
# trigger sets `scoreboard players set #a6q hr 1` (any executor) while she fights.
execute if score @s grgT matches 1.. run return 0
execute if score #pat hr matches 0 if score #ph hr matches 1 run function rlk:boss/scarlet/core/hit_rec
execute if score #pat hr matches 0 if score #ph hr matches 7 run function rlk:boss/scarlet/core/hit_rec
