# (@s = 플레이어) 한 줄 보내기. 전투 중에 홍련의 대사가 떠 있으면(#tkA sk 1: view/talk/tick) 대사를 앞(아래)에 붙여 같이 보낸다
scoreboard players set #hT sk 0
execute if score #tkA sk matches 1 run return run title @s actionbar ["",{nbt:"d",storage:"rlk:talk",interpret:true},{nbt:"v",storage:"rlk:hud",interpret:true}]
title @s actionbar {nbt:"v",storage:"rlk:hud",interpret:true}
