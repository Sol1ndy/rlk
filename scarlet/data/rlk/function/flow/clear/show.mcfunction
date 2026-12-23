# 클리어 (@s = 플레이어, at @s): 완료 소리, flow/text 의 clear 글(있으면). 플레이어는 경기장에 그대로 있다(틈은 열림).
# 다시 하기는 트리거로: /trigger flRetry set 1 = 다시 도전(경기장 입구로) · 2 = 처음부터(스폰 공터로) — flow/retry
scoreboard players set #flCl fl 0
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1
scoreboard players set @s flRetry 0
scoreboard players enable @s flRetry
function rlk:flow/say {k:"clear"}
