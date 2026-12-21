# 클리어 화면 (@s = 플레이어, at @s): 큰 제목 「CLEAR」 + 아랫줄 「홍련 격파 m:ss」(홍련전 시간), 채팅에 걸린 시간 · 시도 횟수 · 골짜기부터의
# 시간과 버튼 [다시 도전](경기장 입구로) · [처음부터](스폰 공터로) — 트리거 flRetry(flow/retry). 플레이어는 경기장에 그대로 있다(틈은 열림).
scoreboard players set #flCl fl 0
function rlk:flow/clear/fmt
title @s times 10 80 20
title @s subtitle {nbt:"txt.clear.s",storage:"rlk:flow",interpret:true}
title @s title {nbt:"txt.clear.t",storage:"rlk:flow",interpret:true}
tellraw @s {nbt:"txt.clear.c",storage:"rlk:flow",interpret:true}
scoreboard players set @s vBig 110
scoreboard players set #flTx fl 110
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1
scoreboard players set @s flRetry 0
scoreboard players enable @s flRetry
