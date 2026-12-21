# The clear title "<name> 처치" ("<name> <cur.winWord>" when the entry sets its own word: hr FN-a), then the reward hook
# of an entry with rwHook (hr FN-b: one literal line per such enabled special, run as the player). No level, no item, no
# gold in this pack: the hook only closes the module's own state.
title @a[tag=player] times 8 50 14
title @a[tag=player] subtitle ""
execute unless data storage rlk:mboss cur.winWord run title @a[tag=player] title [{nbt:"cur.title",storage:"rlk:mboss",interpret:true},{text:" 처치",color:"#FFE08A",bold:true}]
execute if data storage rlk:mboss cur.winWord run title @a[tag=player] title [{nbt:"cur.title",storage:"rlk:mboss",interpret:true},{text:" "},{nbt:"cur.winWord",storage:"rlk:mboss",color:"#FFE08A",bold:true}]
scoreboard players set @a[tag=player] vBig 72
scoreboard players set @a[tag=player] ttlT 72
# hr FN-b: per-special reward hooks (registry rwHook)
execute if data storage rlk:mboss cur{id:"scarlet"} as @a[tag=player,limit=1] run function rlk:boss/scarlet/reward
