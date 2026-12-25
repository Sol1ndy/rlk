# repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, the throw, the kick; HP steps at 49 / 101 / 129; locked 0-148, the bars on.
# 이번 틱의 잠금 (@s = 보스의 몸, #sq 0..147 의 모든 틱): 프레임워크가 플레이어를 잡아 두게 하는 요청(#mbCam mb 1; mboss/main 이 틱마다 지운다),
# 장면의 시계로 도는 배우, 카메라 줄(건너뛴 뒤에는 seq/repel/skip 이 세운 그대로 둔다).
# #sq_h = 이 장면에서 플레이어가 잡힌 적이 있다. 그런데 지금 풀려 있으면 풀릴 때 걷힌 것을 되돌리고(again) 이번 틱에 다시 잡는다. 한 번 풀렸다고 남은
# 장면을 풀린 채로 두지 않는다. 배우가 없으면 이 틱의 모습으로 다시 세운다(actor). 개발자 모드(플레이어가 몸)에서는 잡지 않는다.
execute if entity @a[tag=player,tag=rlk_mb_camh] run scoreboard players set #sq_h hr 1
execute if score #sq_h hr matches 1 unless entity @a[tag=player,tag=rlk_mb_camh] unless entity @a[tag=player,tag=rlk_body] run function rlk:boss/scarlet/seq/repel/again
scoreboard players set #mbCam mb 1
execute unless entity @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] unless entity @a[tag=player,tag=rlk_body] run function rlk:boss/scarlet/seq/repel/actor
execute unless score #sq_skd hr matches 99 run scoreboard players operation #cavT cine = #sq hr
execute as @a[tag=player,limit=1] run function rlk:char/cine/tick
execute if score #mbCamN mb matches 1 run function rlk:boss/scarlet/seq/repel/recam
execute unless score #sq_skd hr matches 99 run function rlk:boss/scarlet/seq/repel/cam
execute if score #sq_skd hr matches 99 if score #sq hr matches 144 as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:mboss/cam/home
