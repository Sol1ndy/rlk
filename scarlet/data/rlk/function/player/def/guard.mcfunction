# @s = 플레이어. 가드 자세(받은 패링 키): 아바타가 조준선을 보며 칼을 세워 든다(클립 guard; 걷는 중이면 다리는 계속 걷는다). 칼끝 앞에 작은 금빛 반짝임
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/face_lock
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/lock
function rlk:char/motion/go/guard
# round W(검토 T3-01: 원작은 접점 0.35~0.2초 전에 칼을 드는 바람 소리가 있다): 가드를 드는 짧은 바람
execute at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.player.attack.sweep player @a[tag=player] ~ ~ ~ 0.35 1.6
execute at @e[tag=rlk_body,limit=1] rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^1.2 ^0.6 run particle minecraft:dust{color:[1.0f,0.86f,0.45f],scale:0.7f} ~ ~ ~ 0.15 0.2 0.15 0 4 normal @a[tag=player]
