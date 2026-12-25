# 퍼펙트 닷지의 0틱 (fx/pd_tick). 앞선 닷지의 조각이 남아 있으면 치우고, 화면 효과를 걸고, 소리를 낸다: 뛰쳐나가는 바람과 낮은 붐이 늘어지며 가라앉는다
# (크기는 평타의 휘두르는 소리만큼. 넷의 꼭대기가 겹쳐 뭉개지지 않는 값이다)
scoreboard players set #pdOn cb 1
kill @e[type=minecraft:item_display,tag=rlk_cb_pd]
execute as @a[tag=player,limit=1] run function rlk:view/post/pdodge
execute at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.breeze.jump player @a[tag=player] ~ ~ ~ 1 0.55
execute at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.illusioner.mirror_move player @a[tag=player] ~ ~ ~ 0.9 0.8
execute at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.ender_dragon.flap player @a[tag=player] ~ ~ ~ 0.7 0.6
execute at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.lightning_bolt.impact player @a[tag=player] ~ ~ ~ 0.2 0.55
